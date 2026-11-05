.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPedSound__InitModelSound:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern sub_4c7300:near
public _sub_4E58C0
public loc_4e58f3
public loc_4e590f
.text segment byte public use32 'CODE'
_sub_4E58C0:
mov eax, dword ptr [esp + 4]
mov eax, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov dx, word ptr [eax + 03Ch]
test dx, dx
mov word ptr [ecx + 092h], dx
jl short loc_4e590f
cmp dx, 6
jge short loc_4e590f
cmp dx, 5
jne short loc_4e58f3
mov eax, dword ptr [eax + 4]
mov dword ptr [esp + 4], eax
jmp near ptr CPedSound__InitModelSound
loc_4e58f3:
mov dx, word ptr [eax + 042h]
test dx, dx
mov word ptr [ecx + 094h], dx
jl short loc_4e590f
mov ecx, eax
call near ptr sub_4c7300
mov al, 1
ret 4
loc_4e590f:
xor al, al
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
