// Form Data Collector - Stores form data in localStorage as user progresses
// This collects data from all pages and submits to Supabase on the final page

class FormDataCollector {
    constructor() {
        this.storageKey = 'david_tursi_jena_form_data';
        this.loadData();
    }

    // Load existing data from localStorage
    loadData() {
        const stored = localStorage.getItem(this.storageKey);
        this.data = stored ? JSON.parse(stored) : {};
    }

    // Save data to localStorage
    saveData() {
        localStorage.setItem(this.storageKey, JSON.stringify(this.data));
    }

    // Collect data from current page
    collectPageData() {
        // Collect all form inputs directly (no FormData needed)
        const inputs = document.querySelectorAll('input, select, textarea');
        
        inputs.forEach(input => {
            if (input.name) {
                if (input.type === 'checkbox') {
                    this.data[input.name] = input.checked;
                } else if (input.type === 'radio') {
                    if (input.checked) {
                        this.data[input.name] = input.value;
                    }
                } else if (input.type === 'hidden') {
                    // Always include hidden inputs
                    const value = input.value.trim();
                    if (value !== '') {
                        this.data[input.name] = value;
                    }
                } else {
                    const value = input.value.trim();
                    if (value) {
                        this.data[input.name] = value;
                    }
                }
            }
        });

        // Special handling for kids_count (if it's a display with buttons)
        const kidsCountInput = document.getElementById('kids_count');
        if (kidsCountInput) {
            const count = parseInt(kidsCountInput.value) || 0;
            this.data.kids_count = count;
        }

        // Special handling for age (if it's a visual slider)
        const ageInput = document.getElementById('age');
        if (ageInput && ageInput.value) {
            this.data.age = parseInt(ageInput.value) || null;
        }

        this.saveData();
    }

    // Get all collected data
    getAllData() {
        return this.data;
    }

    // Clear all data
    clearData() {
        this.data = {};
        localStorage.removeItem(this.storageKey);
    }

    // Prepare data for Supabase submission
    prepareForSubmission() {
        const data = { ...this.data };
        
        // Convert string numbers to integers
        if (data.age !== undefined && data.age !== null && data.age !== '') {
            data.age = parseInt(data.age);
        } else {
            data.age = null;
        }
        
        if (data.height !== undefined && data.height !== null && data.height !== '') {
            data.height = parseInt(data.height);
        } else {
            data.height = null;
        }
        
        if (data.kids_count !== undefined) {
            data.kids_count = parseInt(data.kids_count) || 0;
        } else {
            data.kids_count = 0;
        }
        
        // Convert boolean strings to actual booleans
        const booleanFields = ['is_non_smoker', 'uses_drugs', 'is_artistic', 'loves_romantic_music', 'is_blonde', 'plays_belot'];
        booleanFields.forEach(field => {
            if (data[field] !== undefined) {
                // Checkboxes: true/false, or string 'true'/'false', or 'on'
                if (typeof data[field] === 'boolean') {
                    // Already boolean, keep it
                } else if (data[field] === 'true' || data[field] === 'on' || data[field] === true) {
                    data[field] = true;
                } else {
                    data[field] = false;
                }
            } else {
                data[field] = false;
            }
        });

        // Remove empty strings, convert to null
        Object.keys(data).forEach(key => {
            if (data[key] === '' || data[key] === undefined) {
                data[key] = null;
            }
        });

        console.log('Prepared data for submission:', data);
        return data;
    }
}

// Initialize collector
const formCollector = new FormDataCollector();

// Auto-collect data when page loads (if there are form fields)
document.addEventListener('DOMContentLoaded', () => {
    formCollector.collectPageData();
});

// Collect data before navigating to next page
document.addEventListener('click', (e) => {
    const link = e.target.closest('a[href*="code"]');
    if (link) {
        formCollector.collectPageData();
    }
});

// Collect data on form input changes
document.addEventListener('change', () => {
    formCollector.collectPageData();
});

document.addEventListener('input', () => {
    formCollector.collectPageData();
});

