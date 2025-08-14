<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class Subject extends Model
{
    use HasFactory;
    protected $fillable = ['roll_no','std_name','class','subject1','subject2','subject3','subject4','subject5','subject6','std_id'];
}
