.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN12CTaskManagerD2Ev
public loc_6816d6
public loc_6816e3
public loc_6816f8
public loc_681704
.text segment byte public use32 'CODE'
_ZN12CTaskManagerD2Ev:
push esi
push edi
mov edi, ecx
xor esi, esi
loc_6816d6:
mov ecx, dword ptr [edi + esi*4]
test ecx, ecx
je short loc_6816e3
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_6816e3:
mov dword ptr [edi + esi*4], 0
inc esi
cmp esi, 5
jl short loc_6816d6
lea esi, [edi + 014h]
mov edi, 6
loc_6816f8:
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_681704
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx]
loc_681704:
mov dword ptr [esi], 0
add esi, 4
dec edi
jne short loc_6816f8
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
