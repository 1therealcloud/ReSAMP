.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _RxLockedPipeDeletePath
public loc_8071a7
.text segment byte public use32 'CODE'
_RxLockedPipeDeletePath:
mov eax, dword ptr [esp + 4]
push esi
test eax, eax
je short loc_8071a7
cmp dword ptr [eax], 0
je short loc_8071a7
mov edx, dword ptr [esp + 0Ch]
test edx, edx
je short loc_8071a7
mov esi, dword ptr [esp + 010h]
test esi, esi
je short loc_8071a7
mov ecx, dword ptr [edx]
push edi
mov edi, dword ptr [eax + 8]
lea ecx, [ecx + ecx*4]
lea ecx, [edi + ecx*8]
pop edi
cmp ecx, esi
jne short loc_8071a7
mov dword ptr [edx], 0FFFFFFFFh
pop esi
ret
loc_8071a7:
xor eax, eax
pop esi
ret
db 090h,090h,090h,090h,090h
.text ends
end
