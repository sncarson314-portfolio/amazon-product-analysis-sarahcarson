# Amazon Product Performance & Customer Review Analysis
## Project Overview
This project uses SQL to explore Amazon product listing data, focusing on product categories, pricing, advertised discounts, and customer ratings. 

The objective was to clean and organize the dataset, perform exploratory data analysis, and identify patterns that could provide insight into product representation, pricing strategies, and customer feedback.

**Tools & Technologies:** SQLite, SQL, DBeaver

## Dataset Description
The dataset, titled *Amazon Sales Data*, contains product information, pricing details, discount percentages, ratings, and customer review information.

**Source:** Amazon Sales Data - Kaggle (https://www.kaggle.com/datasets/karkavelrajaj/amazon-sales-dataset)

### Dataset Statistics:
- Total records: 1,465
- Total columns: 16
- Unique products: 1,351
- Unique category paths: 211
- Unique review IDs: 1,194
- Database: SQLite

*Note: Despite the dataset's name, this analysis focuses on product listings and customer ratings rather than actual sales transactions. The dataset does not contain transaction dates, units sold, or revenue.*

## Data Cleaning and Preparation:
The original dataset was imported into SQLite, where all 16 columns were initially stored as text. A separate cleaned table was created while preserving the original raw dataset. 

My cleaning steps included:

- Converted discounted prices and actual prices from currency-formatted text into numeric values.
- Removed percentage symbols and converted discount percentages into numeric values.
- Converted product ratings into numeric values.
- Replaced one invalid rating entry with NULL.
- Converted rating counts into integers by removing comma separators.
- Preserved missing rating counts as NULL rather than assuming they represented zero.
- Investigated repeated product IDs and retained the original records to avoid arbitrarily removing potentially meaningful differences.
- Validated numeric values to check for negative prices, invalid discounts, and ratings outside the expected range.

### Duplicate Investigation
This dataset contained 92 product IDs that appeared more than once.

Further investigation revealed there were no completely identical rows.

- 19 pairs of records matched across 15 or 16 columns, differing only in the product link.
- Other repeated product IDs contained differences in pricing, discount percentages, or rating counts.

**Final decision:** All original records were preserved. Without additional information about the source of these differences, removing records could result in the loss of potentially meaningful information. More information about how Amazon creates product links would've been necessary to make a different decision. 

### Missing and Invalid Values
- Two missing rating counts were identified.
- One invalid rating entry was identified and converted to NULL.
- Missing rating counts were retained as NULL because the actual values were unknown.

The resulting cleaned table contains all 1,465 original records. 

## Exploratory Data Analysis
SQL queries were used to investigate the following questions:
1. How many products, categories, and customer reviews are represented in the dataset?
2. Which categories contain the most products?
3. Which categories have the highest average ratings?
4. Which products have the most customer ratings?
5. Which categories have the highest average advertised discounts?
6. Do higher advertised discounts correspond with higher average ratings?

## Key Findings

#### 1. Dataset Overview
The dataset contains 1,465 records representing 1,351 unique products, 211 distinct category paths, and 1,194 unique review IDs. This indicates that some products appear multiple times.

#### 2. Most Represented Product Categories
USB cables were the most represented product category, with 161 unique products. Smartphones and smartwatches followed with 68 and 62 products, respectively. 

Electronics-related categories made up a large portion of the most represented categories.

#### 3. Categories with the Highest Average Ratings
Screen protectors ranked first, with an average rating of 4.47 across 7 unique products. Other highly rated categories included:

- Air fryers: 4.47 across 5 products.
- Disposable batteries: 4.41 across 7 products.
- External hard drives: 4.40 across 6 products.
- Gaming mice: 4.38 across 6 products.

Categories were filtered to include at least five unique products to reduce the influence of categories with very small product counts.

#### 4. Products with the Most Customer Ratings
Amazon Basics HDMI cables had the highest customer rating counts in the dataset, with three distinct product listings recording approximately 426,973 ratings each.

boAt Basshead 100 earphones and Redmi smartphones also appeared frequently among the most-rated products.

These results demonstrate that a product's rating volume and average rating provide different perspectives on customer feedback. 

#### 5. Categories with the Highest Average Advertised Discounts
Mobile stands had the highest average advertised discount at 76.40% across 10 unique products. 

Other notable categories included:

- Smartwatches: 69.82% across 62 products
- Mobile screen protectors: 66.86% across 7 products.
- Stylus pens: 64.63% across 5 products.
- HDMI cables: 59.79% across 21 products.

Smartwatches were particularly interesting because they also appeared among the most represented product categories. 

#### 6. Relationship Between Advertised Discounts and Average Ratings
Products were grouped into four discount ranges to compare average ratings.

- Low Discount Group (<25%): 227 unique products, 4.18 average rating.
- Moderate Discount (25-49%): 461 unique products, 4.11 average rating.
- High Discount (50-74%): 507 unique products, 4.08 average rating.
- Very High Discount(75%+): 155 unique products, 4.01 average rating.

The results show a gradual decline in average ratings as advertised discount percentages increase.

Low-discount products had an average rating of 4.18, compared with 4.01 for products with very high discounts.

This suggests a slight negative association between advertised discount levels and average product ratings in this dataset. However, this does not establish a causal relationship.

## Limitations and Considerations
- Repeated product IDs contained differences in certain product attributes. All records were retained to avoid making unsupported assumptions about which listing was correct.
- Some separate product listings had identical or nearly identical rating counts. Further investigation suggested that these listings often represented different variations of the same product, such as different colors. These variations may share customer rating information, which could explain the similar counts. The dataset does not provide enough information to confirm how ratings are shared across product variations.
- The dataset contains product listing information rather than actual sales transactions. Therefore, rating counts should not be interpreted as units sold.
- Advertised discounts are based on the recorded actual and discounted prices and have not been independently verified.
- Category analysis uses the full hierarchical category paths rather than combining products into broader parent categories.

## Conclusion
This project provided an opportunity to apply SQL to a real-world product dataset, from initial data cleaning and validation through exploratory analysis.

The analysis identified the most represented product categories, categories with high average ratings and advertised discounts, and products with substantial customer rating counts. It also revealed a slight negative association between advertised discount levels and average ratings.

Throughout the project, particular attention was given to data quality, duplicate investigation, and avoiding unsupported conclusions.
