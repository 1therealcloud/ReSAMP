.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN12CTaskComplex10SetSubTaskEP5CTask
public loc_61a449
public loc_61a453
.text segment byte public use32 'CODE'
_ZN12CTaskComplex10SetSubTaskEP5CTask:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
push edi
mov edi, dword ptr [esp + 0Ch]
cmp ecx, edi
je short loc_61a453
test ecx, ecx
je short loc_61a449
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_61a449:
test edi, edi
mov dword ptr [esi + 8], edi
je short loc_61a453
mov dword ptr [edi + 4], esi
loc_61a453:
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
