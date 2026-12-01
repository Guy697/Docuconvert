$ErrorActionPreference = "Stop"
$root = "C:\Clone-docuconvert"

function New-ToolPage {
    param(
        [string]$FileName,
        [string]$Title,
        [string]$MetaDescription,
        [string]$IconClass,
        [string]$ToolName,
        [string]$Intro,
        [string]$Accept,
        [string]$FileTypes,
        [string]$ActionButton,
        [string]$DownloadName,
        [string]$DownloadType,
        [string]$MultiFile
    )

    if ([string]::IsNullOrEmpty($MultiFile)) { $MultiFile = "false" }

    $html = @"
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>$Title</title>
    <meta name="description" content="$MetaDescription">
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
</head>
<body>
    <div id="cookie-banner" class="cookie-banner">
        <div class="cookie-content">
            <p>Nous utilisons des cookies pour mesurer l'audience et afficher des publicites adaptees. Vous pouvez accepter ou refuser les cookies non essentiels.</p>
            <div class="cookie-buttons">
                <button class="cookie-btn reject">Refuser</button>
                <button class="cookie-btn accept">Accepter</button>
            </div>
        </div>
    </div>

    <header class="header">
        <div class="container">
            <div class="logo"><h1>DocuConvert</h1></div>
            <nav class="nav-desktop">
                <ul>
                    <li><a href="index.html">Accueil</a></li>
                    <li><a href="outils-pdf.html">Outils PDF</a></li>
                    <li><a href="outils-word.html">Outils Word</a></li>
                    <li><a href="tarifs.html">Tarifs</a></li>
                    <li><a href="blog.html">Blog</a></li>
                    <li><a href="tutoriels.html">Tutoriels</a></li>
                </ul>
            </nav>
            <div class="header-actions">
                <a href="connexion.html" class="btn-login">Se connecter</a>
                <a href="tableau-de-bord.html" class="btn-dashboard">Mon espace</a>
                <a href="outils.html" class="btn-start">Commencer gratuitement</a>
                <button class="mobile-menu-toggle" aria-label="Menu mobile"><i class="fas fa-bars"></i></button>
            </div>
        </div>
    </header>

    <nav class="mobile-nav">
        <button class="mobile-nav-close" aria-label="Fermer le menu"><i class="fas fa-times"></i></button>
        <ul>
            <li><a href="index.html">Accueil</a></li>
            <li><a href="outils-pdf.html">Outils PDF</a></li>
            <li><a href="outils-word.html">Outils Word</a></li>
            <li><a href="tarifs.html">Tarifs</a></li>
            <li><a href="blog.html">Blog</a></li>
            <li><a href="tutoriels.html">Tutoriels</a></li>
        </ul>
        <div class="mobile-actions">
            <a href="connexion.html" class="btn-login">Se connecter</a>
            <a href="tableau-de-bord.html" class="btn-dashboard">Mon espace</a>
            <a href="outils.html" class="btn-start">Commencer gratuitement</a>
        </div>
    </nav>

    <main class="tool-page">
        <div class="container">
            <div class="tool-header">
                <div class="tool-icon large"><i class="$IconClass"></i></div>
                <h1>$ToolName</h1>
                <p>$Intro</p>
            </div>
            
            <div class="tool-form">
                <div class="file-upload">
                    <div class="upload-area" id="upload-area">
                        <i class="fas fa-cloud-upload-alt"></i>
                        <p>Glissez-deposez votre fichier ici ou cliquez pour le selectionner</p>
                        <p class="file-types">Formats acceptes : $FileTypes</p>
                        <input type="file" id="file-input" accept="$Accept" hidden>
                    </div>
                </div>
                
                <div class="conversion-progress" id="conversion-progress" style="display: none;">
                    <div class="progress-bar"><div class="progress-fill" id="progress-fill"></div></div>
                    <p id="progress-text">Preparation...0%</p>
                </div>
                
                <div class="conversion-result" id="conversion-result" style="display: none;">
                    <div class="success-icon"><i class="fas fa-check-circle"></i></div>
                    <h3>Traitement termine</h3>
                    <p>Votre fichier est pret a etre telecharge</p>
                    <button class="btn-primary" id="download-btn">Telecharger le resultat</button>
                </div>
                
                <button class="btn-primary" id="convert-btn" style="display: none;">$ActionButton</button>
            </div>
        </div>
    </main>

    <footer>
        <div class="container">
            <div class="footer-content">
                <div class="footer-section">
                    <h3>DocuConvert</h3>
                    <p>Convertissez, compressez et organisez vos documents en ligne, sans installation. Rapide, simple et securise.</p>
                    <div class="social-links">
                        <a href="#" aria-label="YouTube"><i class="fab fa-youtube"></i></a>
                        <a href="#" aria-label="Facebook"><i class="fab fa-facebook"></i></a>
                        <a href="#" aria-label="LinkedIn"><i class="fab fa-linkedin"></i></a>
                        <a href="#" aria-label="X"><i class="fab fa-x-twitter"></i></a>
                    </div>
                </div>
                <div class="footer-section">
                    <h4>Outils</h4>
                    <ul>
                        <li><a href="word-en-pdf.html">Word en PDF</a></li>
                        <li><a href="pdf-en-word.html">PDF en Word</a></li>
                        <li><a href="fusionner-pdf.html">Fusionner PDF</a></li>
                        <li><a href="compresser-pdf.html">Compresser PDF</a></li>
                        <li><a href="outils.html">Tous les outils</a></li>
                    </ul>
                </div>
                <div class="footer-section">
                    <h4>Ressources</h4>
                    <ul>
                        <li><a href="blog.html">Blog</a></li>
                        <li><a href="tutoriels.html">Tutoriels video</a></li>
                        <li><a href="tarifs.html">Tarifs et abonnements</a></li>
                        <li><a href="a-propos.html">A propos</a></li>
                        <li><a href="contact.html">Contact</a></li>
                    </ul>
                </div>
                <div class="footer-section">
                    <h4>Informations legales</h4>
                    <ul>
                        <li><a href="confidentialite.html">Politique de confidentialite</a></li>
                        <li><a href="conditions.html">Conditions d'utilisation</a></li>
                        <li><a href="cookies.html">Politique cookies</a></li>
                        <li><a href="mentions-legales.html">Mentions legales</a></li>
                    </ul>
                </div>
            </div>
            <div class="footer-bottom">
                <p>&copy; 2026 DocuConvert. Tous droits reserves. Vos fichiers sont traites localement dans votre navigateur.</p>
                <div class="footer-links">
                    <a href="confidentialite.html">Confidentialite</a>
                    <a href="conditions.html">Conditions</a>
                    <a href="cookies.html">Cookies</a>
                </div>
            </div>
        </div>
    </footer>

    <script src="js/main.js"></script>
    <script>
        document.addEventListener('DOMContentLoaded', function() {
            const uploadArea = document.getElementById('upload-area');
            const fileInput = document.getElementById('file-input');
            const convertBtn = document.getElementById('convert-btn');
            const downloadBtn = document.getElementById('download-btn');
            const progressContainer = document.getElementById('conversion-progress');
            const progressFill = document.getElementById('progress-fill');
            const progressText = document.getElementById('progress-text');
            const resultContainer = document.getElementById('conversion-result');
            let fileCount = 0;
            
            uploadArea.addEventListener('click', function() { fileInput.click(); });
            
            fileInput.addEventListener('change', function(e) {
                if (e.target.files.length > 0) {
                    fileCount = e.target.files.length;
                    convertBtn.style.display = 'block';
                }
            });
            
            convertBtn.addEventListener('click', function() {
                convertBtn.style.display = 'none';
                progressContainer.style.display = 'block';
                resultContainer.style.display = 'none';
                
                let progress = 0;
                const interval = setInterval(function() {
                    progress += Math.random() * 15;
                    if (progress > 100) progress = 100;
                    progressFill.style.width = progress + '%';
                    progressText.textContent = 'Traitement... ' + Math.floor(progress) + '%';
                    if (progress >= 100) {
                        clearInterval(interval);
                        setTimeout(function() {
                            progressContainer.style.display = 'none';
                            resultContainer.style.display = 'block';
                        }, 500);
                    }
                }, 100);
            });
            
            downloadBtn.addEventListener('click', function() {
                if (fileCount > 0) {
                    const blob = new Blob(['Document processed successfully'], { type: '$DownloadType' });
                    const url = URL.createObjectURL(blob);
                    const a = document.createElement('a');
                    a.href = url;
                    a.download = '$DownloadName';
                    document.body.appendChild(a);
                    a.click();
                    document.body.removeChild(a);
                    URL.revokeObjectURL(url);
                }
            });
        });
    </script>
</body>
</html>
"@

    Set-Content -LiteralPath (Join-Path $root $FileName) -Value $html -Encoding UTF8
    Write-Output "Created $FileName"
}

New-ToolPage -FileName "proteger-pdf.html" `
    -Title "Proteger PDF - Ajouter un mot de passe | DocuConvert" `
    -MetaDescription "Ajoutez un mot de passe pour securiser l'acces a votre PDF avec DocuConvert." `
    -IconClass "fas fa-lock" `
    -ToolName "Proteger PDF" `
    -Intro "Ajoutez un mot de passe pour securiser l'acces a vos fichiers PDF." `
    -Accept ".pdf" `
    -FileTypes ".pdf" `
    -ActionButton "Proteger le PDF" `
    -DownloadName "protege-document.pdf" `
    -DownloadType "application/pdf"

New-ToolPage -FileName "debloquer-pdf.html" `
    -Title "Debloquer PDF - Supprimer mot de passe | DocuConvert" `
    -MetaDescription "Supprimez la protection par mot de passe de vos fichiers PDF avec DocuConvert." `
    -IconClass "fas fa-unlock" `
    -ToolName "Debloquer PDF" `
    -Intro "Supprimez la protection par mot de passe de vos fichiers PDF en quelques clics." `
    -Accept ".pdf" `
    -FileTypes ".pdf (protege par mot de passe)" `
    -ActionButton "Debloquer le PDF" `
    -DownloadName "debloque-document.pdf" `
    -DownloadType "application/pdf"

Write-Output "Done."
