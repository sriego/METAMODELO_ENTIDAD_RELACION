using Microsoft.VisualStudio.Modeling;

namespace UPM_IPS.EARSRCNRRDERAWebBD
{
    partial class FixUpDiagram
    {
        private ModelElement GetParentForPageStyle(PageStyle elem)
        {
            return elem.Entity;
        }

        private ModelElement GetParentForFieldStyle(FieldStyle elem)
        {
            return elem.Attribute;
        }
        private ModelElement GetParentForDomainConstraint(DomainConstraint elem)
        {
            return elem.Attribute;
        }
    }
}
