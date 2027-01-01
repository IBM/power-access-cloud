<#macro show social>
  <div id="kc-social-providers" class="${properties.kcFormSocialAccountSectionClass!}">
      <div class="form-group">
          <hr class="kc-social-divider"/>
      </div>

      <ul class="${properties.kcFormSocialAccountListClass!} <#if social.providers?size gt 3>${properties.kcFormSocialAccountListGridClass!}</#if>">
          <#list social.providers as p>
              <li class="<#if social.providers?size gt 3>${properties.kcFormSocialAccountGridItem!}<#else>${properties.kcFormSocialAccountListItemClass!}</#if>">
                  <a data-once-link 
                     data-disabled-class="${properties.kcFormSocialAccountListButtonDisabledClass!}" 
                     id="social-${p.alias}"
                     class="${properties.kcFormSocialAccountListButtonClass!}" 
                     aria-label="${p.displayName}"
                     type="button" 
                     href="${p.loginUrl}">
                        <#if p.iconClasses?has_content>
                            <span class="${p.iconClasses!}">${p.displayName!}</span>
                        <#else>
                        <#switch p.alias>
                            <#case "github">
                                <img src="${url.resourcesPath}/img/social/github.svg" aria-hidden="true" alt="">
                                <#break>
                            <#default>
                                <img src="${url.resourcesPath}/img/social/default.svg" aria-hidden="true" alt="">
                        </#switch>
                            <span class="${properties.kcFormSocialAccountNameClass!}">${p.displayName!}</span>
                        </#if>
                  </a>
              </li>
          </#list>
      </ul>
  </div>
</#macro>
