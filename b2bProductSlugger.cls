public with sharing class b2bProductSlugger {

    @InvocableMethod(label='Generate Product Slug' description='Converts a product name into a URL-friendly slug.')
    public static List<SlugOutput> generateSlug(List<SlugInput> inputs) {
        List<SlugOutput> outputs = new List<SlugOutput>();

        for (SlugInput input : inputs) {
            SlugOutput out = new SlugOutput();
            out.slug = getProductSlug(input.productName);
            outputs.add(out);
        }

        return outputs;
    }

    // Slug logic based on B2B Quickstart patterns
    private static String getProductSlug(String name) {
        if (String.isBlank(name)) {
            return 'product';
        }
        
        // Lowercase, remove special chars, replace spaces with hyphens
        String slug = name.toLowerCase().replaceAll('[^a-z0-9\\s]', '');
        return slug.trim().replaceAll('\\s+', '-');
    }

    public class SlugInput {
        @InvocableVariable(label='Product Name' required=true)
        public String productName;
    }

    public class SlugOutput {
        @InvocableVariable(label='Generated Slug')
        public String slug;
    }
}