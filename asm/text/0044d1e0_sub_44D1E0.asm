.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_44D1E0
public loc_44d20a
.text segment byte public use32 'CODE'
_sub_44D1E0:
mov edx, dword ptr [esp + 4]
push esi
push edi
mov edi, dword ptr [esp + 010h]
mov eax, edi
and eax, 01FFh
movsx eax, ax
mov esi, dword ptr [ecx + eax*4 + 4]
lea eax, [ecx + eax*4 + 4]
mov dword ptr [edx], esi
mov dword ptr [edx + 4], eax
mov esi, dword ptr [eax]
test esi, esi
je short loc_44d20a
mov dword ptr [esi + 4], edx
loc_44d20a:
mov dword ptr [eax], edx
mov word ptr [edx + 0Eh], di
mov eax, dword ptr [ecx + 03544h]
inc eax
pop edi
mov dword ptr [ecx + 03544h], eax
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
