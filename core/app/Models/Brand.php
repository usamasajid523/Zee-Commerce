<?php

namespace App\Models;

use App\Constants\Status;
use App\Traits\GlobalStatus;
use Illuminate\Database\Eloquent\Model;

class Brand extends Model
{
    use GlobalStatus;

    public function scopeFeatured($query)
    {
        return $query->where('featured', Status::YES);
    }
    public function product()
    {
        return $this->hasMany(Product::class);
    }

    public function imageShow()
    {
        return getImage(getFilePath('brand') . '/' . $this->image, getFileSize('brand'));
    }

    //Scope
    public function scopeAvailable($query)
    {
        return $query->active()->whereHas('product', function ($product) {
            $product->active()->whereHas('category', function ($category) {
                $category->active();
            })->whereHas('subcategory', function ($subcategory) {
                $subcategory->active();
            });
        });
    }
}
