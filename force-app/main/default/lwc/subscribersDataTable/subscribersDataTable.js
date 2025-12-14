import { LightningElement, track } from 'lwc';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
import getSubscribers from '@salesforce/apex/SubscribersListLwcController.getSubscribers';

const COLUMNS = [
    { label: 'Name', fieldName: 'Name', type: 'text', sortable: true },
    { label: 'Phone', fieldName: 'Phone__c', type: 'phone', sortable: true },
    { label: 'Email', fieldName: 'Email__c', type: 'email', sortable: true },
    { label: 'Data Used', fieldName: 'Data_Used__c', type: 'number', sortable: true },
    { label: 'Country', fieldName: 'Country__c', type: 'text', sortable: true },
    { label: 'Date Joined', fieldName: 'Date_Joined__c', type: 'date', sortable: true },
    { label: 'Status', fieldName: 'Status__c', type: 'text', sortable: true }
];

const PAGE_SIZE = 10;

export default class SubscribersDataTable extends LightningElement {
    columns = COLUMNS;
    @track subscribers = [];
    searchTerm = '';
    includeDisconnected = false;
    currentPage = 1;
    totalRecords = 0;
    totalPages = 0;
    isLoading = false;

    connectedCallback() {
        this.loadSubscribers();
    }

    loadSubscribers() {
        this.isLoading = true;
        getSubscribers({searchTerm: this.searchTerm, includeDisconnected: this.includeDisconnected, pageSize: PAGE_SIZE, pageNumber: this.currentPage})
            .then(result => {
                this.subscribers = result.records;
                this.totalRecords = result.totalRecords;
                this.totalPages = result.totalPages;

                if (!result.records || result.records.length === 0) {
                    this.showToast('No Data Retrieved', 'No subscribers matching your criteria.', 'warning');
                }
            })
            .catch(error => {
                this.showToast('Error', error.body?.message || 'An error occurred while loading subscribers.', 'error');
            })
            .finally(() => {
                this.isLoading = false;
            });
    }

    showToast(title, message, variant) {
        this.dispatchEvent(new ShowToastEvent({ title, message, variant }));
    }

    handleSearchChange(event) {
        this.searchTerm = event.target.value;
        if (this.searchTerm === '') {
            this.currentPage = 1;
            this.loadSubscribers();
        }
    }

    handleDisconnectedChange(event) {
        this.includeDisconnected = event.target.checked;
        this.currentPage = 1;
        this.loadSubscribers();
    }

    handleSearch() {
        this.currentPage = 1;
        this.loadSubscribers();
    }

    handleFirstPage() {
        this.currentPage = 1;
        this.loadSubscribers();
    }

    handlePreviousPage() {
        if (this.currentPage > 1) {
            this.currentPage--;
            this.loadSubscribers();
        }
    }

    handleNextPage() {
        if (this.currentPage < this.totalPages) {
            this.currentPage++;
            this.loadSubscribers();
        }
    }

    handleLastPage() {
        this.currentPage = this.totalPages;
        this.loadSubscribers();
    }

    get hasRecords() {
        return this.subscribers && this.subscribers.length > 0;
    }

    get isFirstPage() {
        return this.currentPage === 1;
    }

    get isLastPage() {
        return this.currentPage >= this.totalPages;
    }

    get startRecord() {
        return (this.currentPage - 1) * PAGE_SIZE + 1;
    }

    get endRecord() {
        const end = this.currentPage * PAGE_SIZE;
        return end > this.totalRecords ? this.totalRecords : end;
    }
}