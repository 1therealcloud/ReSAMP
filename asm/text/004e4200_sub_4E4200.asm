.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
public _sub_4E4200
public loc_4e4225
public loc_4e4243
public loc_4e424d
.text segment byte public use32 'CODE'
_sub_4E4200:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov ax, word ptr [edx + 03Ch]
test ax, ax
jl short loc_4e424d
db 066h,03Dh,06h,00h ; cmp ax, 6
jge short loc_4e424d
db 066h,03Dh,05h,00h ; cmp ax, 5
jne short loc_4e4225
mov al, 1
ret 4
loc_4e4225:
mov edx, dword ptr [edx + 028h]
cmp edx, 5
mov eax, 1
je short loc_4e4243
cmp edx, 016h
je short loc_4e4243
mov word ptr [ecx + 096h], 0
ret 4
loc_4e4243:
mov word ptr [ecx + 096h], ax
ret 4
loc_4e424d:
xor al, al
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
