<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;

class AssignedTeacherSubject extends Model
{
    use HasFactory;
    protected $fillable = ['teachername','teacherid','class','subject'];
}
