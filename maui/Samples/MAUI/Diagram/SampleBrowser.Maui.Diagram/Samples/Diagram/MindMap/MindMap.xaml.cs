using SampleBrowser.Maui.Base;

namespace SampleBrowser.Maui.Diagram.SfDiagram;

public partial class MindMap : SampleView
{
    public MindMap()
    {
        InitializeComponent();
        sfDiagram.UserHandleClicked += OnUserHandleClicked;
    }

    private void OnUserHandleClicked(object? sender, Syncfusion.Maui.Diagram.UserHandleClickedEventArgs e)
    {
        if (BindingContext is MindMapViewModel viewModel && e.Data is MindMapItem item)
            viewModel.OnUserHandleClicked(e.Name, item);
    }
}
