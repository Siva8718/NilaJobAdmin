function ReplaceInFile($path) {
    $c = Get-Content $path -Raw

    # CSS classes and IDs (kebab-case)
    $c = $c -replace 'test-nav-btn', 'map-employer-btn'
    $c = $c -replace 'test-popup-overlay', 'map-employer-overlay'
    $c = $c -replace 'testPopupOverlay', 'mapEmployerOverlay'
    $c = $c -replace 'test-popup-header', 'map-employer-popup-header'
    $c = $c -replace 'test-popup-close', 'map-employer-popup-close'
    $c = $c -replace 'test-popup-body', 'map-employer-popup-body'
    $c = $c -replace 'test-popup-footer', 'map-employer-popup-footer'
    $c = $c -replace 'test-popup', 'map-employer-popup'
    $c = $c -replace 'testPopupOpen', 'mapEmployerPopupOpen'
    $c = $c -replace 'test-search-box', 'map-employer-search-box'
    $c = $c -replace 'testSearch', 'mapEmployerSearch'
    $c = $c -replace 'test-checkbox-list', 'map-employer-list'
    $c = $c -replace 'testCheckboxList', 'mapEmployerList'
    $c = $c -replace 'test-checkbox-item', 'map-employer-item'
    $c = $c -replace 'test-employer-checkbox', 'map-employer-radio'
    $c = $c -replace 'testEmployerRadio', 'mapEmployerRadio'
    $c = $c -replace 'test-cancel-btn', 'map-employer-cancel-btn'
    $c = $c -replace 'test-ok-btn', 'map-employer-ok-btn'

    # JS functions
    $c = $c -replace 'openTestPopup', 'openMapEmployerPopup'
    $c = $c -replace 'closeTestPopup', 'closeMapEmployerPopup'
    $c = $c -replace 'filterTestCheckboxes', 'filterMapEmployers'
    $c = $c -replace 'bindTestEmployers', 'bindMapEmployers'
    $c = $c -replace 'getSelectedTests', 'getSelectedEmployer'

    # VB function/script key names
    $c = $c -replace 'LoadTestEmployers', 'LoadMapEmployers'
    $c = $c -replace 'BindTestEmployers', 'BindMapEmployers'

    # CSS comment
    $c = $c -replace '/\* Test Navigation Button \*/', '/* Map Employer Button */'
    $c = $c -replace '/\* Test Popup \*/', '/* Map Employer Popup */'

    Set-Content $path $c -NoNewline
    Write-Host "Done: $path"
}

ReplaceInFile 'D:\GITHUB\admin.nilajobs.com\admin_panel\JobEdit.aspx'
ReplaceInFile 'D:\GITHUB\admin.nilajobs.com\admin_panel\JobEdit.aspx.vb'
