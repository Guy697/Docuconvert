// Main JavaScript for DocuConvert

document.addEventListener('DOMContentLoaded', function() {
    // Initialize all components
    initMobileNav();
    initCookieBanner();
    initConversionTool();
    initSmoothScroll();
    initPricingSelection();
});

// Mobile Navigation
function initMobileNav() {
    const toggleBtn = document.querySelector('.mobile-menu-toggle');
    const mobileNav = document.querySelector('.mobile-nav');
    const closeBtn = document.querySelector('.mobile-nav-close');

    if (toggleBtn && mobileNav) {
        toggleBtn.addEventListener('click', function() {
            mobileNav.classList.add('active');
            document.body.style.overflow = 'hidden';
        });
    }

    if (closeBtn && mobileNav) {
        closeBtn.addEventListener('click', function() {
            mobileNav.classList.remove('active');
            document.body.style.overflow = '';
        });
    }

    // Close on link click
    const mobileLinks = document.querySelectorAll('.mobile-nav a');
    mobileLinks.forEach(link => {
        link.addEventListener('click', function() {
            mobileNav.classList.remove('active');
            document.body.style.overflow = '';
        });
    });

    // Close on outside click
    mobileNav.addEventListener('click', function(e) {
        if (e.target === mobileNav) {
            mobileNav.classList.remove('active');
            document.body.style.overflow = '';
        }
    });
}

// Cookie Banner
function initCookieBanner() {
    const banner = document.getElementById('cookie-banner');
    const acceptBtn = document.querySelector('.cookie-btn.accept');
    const rejectBtn = document.querySelector('.cookie-btn.reject');

    // Check if user has made a choice
    const cookieChoice = localStorage.getItem('cookie-consent');
    if (cookieChoice) {
        banner.classList.add('hidden');
    }

    if (acceptBtn) {
        acceptBtn.addEventListener('click', function() {
            localStorage.setItem('cookie-consent', 'accepted');
            banner.classList.add('hidden');
        });
    }

    if (rejectBtn) {
        rejectBtn.addEventListener('click', function() {
            localStorage.setItem('cookie-consent', 'rejected');
            banner.classList.add('hidden');
        });
    }
}

// Conversion Tool
function initConversionTool() {
    const uploadArea = document.getElementById('upload-area');
    const fileInput = document.getElementById('file-input');
    const convertBtn = document.getElementById('convert-btn');
    const downloadBtn = document.getElementById('download-btn');
    const progressContainer = document.getElementById('conversion-progress');
    const progressFill = document.getElementById('progress-fill');
    const progressText = document.getElementById('progress-text');
    const resultContainer = document.getElementById('conversion-result');
    const toolSelect = document.getElementById('tool-select');

    if (!uploadArea || !fileInput) return;

    let selectedFile = null;
    let selectedTool = '';

    // Drag and drop
    uploadArea.addEventListener('dragover', function(e) {
        e.preventDefault();
        uploadArea.classList.add('dragover');
    });

    uploadArea.addEventListener('dragleave', function() {
        uploadArea.classList.remove('dragover');
    });

    uploadArea.addEventListener('drop', function(e) {
        e.preventDefault();
        uploadArea.classList.remove('dragover');
        const files = e.dataTransfer.files;
        if (files.length > 0) {
            handleFileSelect(files[0]);
        }
    });

    // Click to select
    uploadArea.addEventListener('click', function() {
        fileInput.click();
    });

    fileInput.addEventListener('change', function() {
        if (this.files.length > 0) {
            handleFileSelect(this.files[0]);
        }
    });

    toolSelect.addEventListener('change', function() {
        selectedTool = this.value;
        updateFileTypes(selectedTool);
        if (selectedFile) {
            convertBtn.style.display = 'block';
        }
    });

    function updateFileTypes(tool) {
        const fileTypesEl = document.querySelector('.file-types');
        const types = {
            'word-pdf': '.docx',
            'pdf-word': '.pdf',
            'img-pdf': '.jpg, .png, .webp',
            'pdf-jpg': '.pdf',
            'merge-pdf': '.pdf (plusieurs fichiers)',
            'compress-pdf': '.pdf',
            'split-pdf': '.pdf'
        };
        if (fileTypesEl && types[tool]) {
            fileTypesEl.textContent = 'Formats acceptes : ' + types[tool];
        }
    }

    function handleFileSelect(file) {
        selectedFile = file;
        uploadArea.innerHTML = `
            <i class="fas fa-file"></i>
            <p>${file.name}</p>
            <p class="file-types">${(file.size / 1024 / 1024).toFixed(2)} MB</p>
            <button class="btn-secondary" style="margin-top: 15px; padding: 8px 16px;" onclick="removeFile(event)">Changer de fichier</button>
        `;
        
        if (selectedTool) {
            convertBtn.style.display = 'block';
        }
    }

    window.removeFile = function(e) {
        e.stopPropagation();
        selectedFile = null;
        fileInput.value = '';
        convertBtn.style.display = 'none';
        uploadArea.innerHTML = `
            <i class="fas fa-cloud-upload-alt"></i>
            <p>Deposez votre fichier ici ou cliquez pour le selectionner</p>
            <p class="file-types">Formats acceptes : .docx</p>
        `;
    }

    // Convert button
    if (convertBtn) {
        convertBtn.addEventListener('click', function() {
            simulateConversion();
        });
    }

    // Download button
    if (downloadBtn) {
        downloadBtn.addEventListener('click', function() {
            // In a real app, this would download the converted file
            alert('Telechargement simule. Dans une vraie application, le fichier converti serait telecharge ici.');
            resetConversion();
        });
    }

    function simulateConversion() {
        convertBtn.style.display = 'none';
        progressContainer.style.display = 'block';
        resultContainer.style.display = 'none';

        let progress = 0;
        const stages = [
            { percent: 10, text: 'Preparation...' },
            { percent: 30, text: 'Chargement du fichier...' },
            { percent: 50, text: 'Conversion en cours...' },
            { percent: 75, text: 'Finalisation...' },
            { percent: 100, text: 'Conversion terminee!' }
        ];

        let stageIndex = 0;
        const interval = setInterval(function() {
            if (stageIndex < stages.length) {
                progress = stages[stageIndex].percent;
                progressFill.style.width = progress + '%';
                progressText.textContent = stages[stageIndex].text + progress + '%';
                stageIndex++;
            } else {
                clearInterval(interval);
                setTimeout(function() {
                    progressContainer.style.display = 'none';
                    resultContainer.style.display = 'block';
                }, 500);
            }
        }, 800);
    }

    function resetConversion() {
        selectedFile = null;
        fileInput.value = '';
        uploadArea.innerHTML = `
            <i class="fas fa-cloud-upload-alt"></i>
            <p>Deposez votre fichier ici ou cliquez pour le selectionner</p>
            <p class="file-types">Formats acceptes : .docx</p>
        `;
        convertBtn.style.display = 'none';
        resultContainer.style.display = 'none';
        toolSelect.value = '';
        selectedTool = '';
    }
}

// Smooth Scroll for anchor links
function initSmoothScroll() {
    document.querySelectorAll('a[href^="#"]').forEach(anchor => {
        anchor.addEventListener('click', function(e) {
            e.preventDefault();
            const target = document.querySelector(this.getAttribute('href'));
            if (target) {
                target.scrollIntoView({
                    behavior: 'smooth',
                    block: 'start'
                });
            }
        });
    });
}

// Pricing Selection (for tarifs.html)
function initPricingSelection() {
    const selectButtons = document.querySelectorAll('.pricing-card .btn-primary, .pricing-card .btn-outline');
    
    selectButtons.forEach(button => {
        button.addEventListener('click', function(e) {
            // Don't prevent default for outline buttons that navigate
            if (this.classList.contains('btn-outline')) return;
            
            e.preventDefault();
            const card = this.closest('.pricing-card');
            const planName = card.querySelector('h3').textContent;
            const planPrice = card.querySelector('.price').textContent;
            
            // Store selected plan in sessionStorage
            sessionStorage.setItem('selectedPlan', JSON.stringify({
                name: planName,
                price: planPrice
            }));
            
            // Navigate to tarifs.html with plan selected
            window.location.href = 'tarifs.html?plan=' + encodeURIComponent(planName);
        });
    });
}

// Form validation helper
function validateEmail(email) {
    const re = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    return re.test(email);
}

// Initialize form handlers
function initFormHandlers() {
    const forms = document.querySelectorAll('form');
    forms.forEach(form => {
        form.addEventListener('submit', function(e) {
            let isValid = true;
            const inputs = form.querySelectorAll('input[required], select[required], textarea[required]');
            
            inputs.forEach(input => {
                if (!input.value.trim()) {
                    isValid = false;
                    input.classList.add('error');
                } else {
                    input.classList.remove('error');
                }
                
                if (input.type === 'email' && !validateEmail(input.value)) {
                    isValid = false;
                    input.classList.add('error');
                }
            });
            
            if (!isValid) {
                e.preventDefault();
                // Show error message
                alert('Veuillez remplir tous les champs obligatoires correctement.');
            }
        });
        
        // Remove error class on input
        form.querySelectorAll('input, select, textarea').forEach(input => {
            input.addEventListener('input', function() {
                this.classList.remove('error');
            });
        });
    });
}

// Utility: Debounce function
function debounce(func, wait) {
    let timeout;
    return function(...args) {
        clearTimeout(timeout);
        timeout = setTimeout(() => func.apply(this, args), wait);
    };
}

// Utility: Format file size
function formatFileSize(bytes) {
    if (bytes === 0) return '0 Bytes';
    const k = 1024;
    const sizes = ['Bytes', 'KB', 'MB', 'GB'];
    const i = Math.floor(Math.log(bytes) / Math.log(k));
    return parseFloat((bytes / Math.pow(k, i)).toFixed(2)) + ' ' + sizes[i];
}