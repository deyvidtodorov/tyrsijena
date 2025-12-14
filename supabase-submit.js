// Supabase Submission Handler
// This file handles submitting form data to Supabase

// IMPORTANT: Replace these with your actual Supabase credentials
const SUPABASE_URL = 'https://mjyahsabbwkhabvrqyob.supabase.co';
const SUPABASE_ANON_KEY = 'sb_publishable_mcRpLpwcUryZyr0deFq6JA_Dt1cLD3V';

// Initialize Supabase client
let supabaseClient = null;

function initSupabase() {
    if (typeof supabase === 'undefined') {
        console.error('Supabase JS library not loaded. Add this to your HTML:');
        console.error('<script src="https://cdn.jsdelivr.net/npm/@supabase/supabase-js@2"></script>');
        return false;
    }
    
    if (SUPABASE_URL === 'YOUR_SUPABASE_PROJECT_URL' || SUPABASE_ANON_KEY === 'YOUR_SUPABASE_ANON_KEY') {
        console.error('Please configure your Supabase credentials in supabase-submit.js');
        return false;
    }
    
    try {
        supabaseClient = supabase.createClient(SUPABASE_URL, SUPABASE_ANON_KEY);
        console.log('Supabase client initialized successfully');
        return true;
    } catch (error) {
        console.error('Error initializing Supabase client:', error);
        return false;
    }
}

async function submitToSupabase(formData) {
    if (!supabaseClient) {
        if (!initSupabase()) {
            return { success: false, error: 'Supabase not initialized' };
        }
    }

    console.log('Attempting to submit to Supabase:', formData);
    console.log('Supabase URL:', SUPABASE_URL);
    console.log('Supabase client initialized:', !!supabaseClient);

    try {
        const { data, error } = await supabaseClient
            .from('responses')
            .insert([formData])
            .select();

        if (error) {
            console.error('Supabase error:', error);
            console.error('Error details:', JSON.stringify(error, null, 2));
            return { success: false, error: error.message };
        }

        console.log('Data submitted successfully:', data);
        return { success: true, data: data[0] };
    } catch (error) {
        console.error('Submission error:', error);
        console.error('Error stack:', error.stack);
        return { success: false, error: error.message || 'Unknown error' };
    }
}

// Handle form submission on final page
document.addEventListener('DOMContentLoaded', () => {
    // Check if we're on the final page (code6.html or code_final.html)
    const isFinalPage = window.location.pathname.includes('code6.html') || window.location.pathname.includes('code_final.html');
    
    // Skip form submission on code_final.html (only show animation)
    if (window.location.pathname.includes('code_final.html')) {
        return;
    }
    
    if (isFinalPage && typeof formCollector !== 'undefined') {
        // Collect final page data
        formCollector.collectPageData();
        
        // Set up submit handler
        const submitButton = document.getElementById('submit-form');
        
        if (submitButton) {
            submitButton.addEventListener('click', async (e) => {
                e.preventDefault();
                
                // Collect final page data one more time
                formCollector.collectPageData();
                
                // Prepare data
                const dataToSubmit = formCollector.prepareForSubmission();
                
                console.log('Submitting data:', dataToSubmit);
                
                // Show loading state
                submitButton.disabled = true;
                const originalText = submitButton.innerHTML;
                submitButton.innerHTML = '<span class="text-lg font-bold tracking-wide">Изпращане...</span>';
                
                // Submit to Supabase
                const result = await submitToSupabase(dataToSubmit);
                
                if (result.success) {
                    // Success - clear form data and redirect
                    formCollector.clearData();
                    submitButton.innerHTML = '<span class="text-lg font-bold tracking-wide">Успешно! 🎉</span>';
                    setTimeout(() => {
                        window.location.href = 'navigation.html';
                    }, 1500);
                } else {
                    // Error
                    alert('Грешка при изпращане: ' + result.error);
                    submitButton.disabled = false;
                    submitButton.innerHTML = originalText;
                }
            });
        }
    }
});

