.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_633970
public loc_633986
.text segment byte public use32 'CODE'
_sub_633970:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov esi, ecx
mov ecx, dword ptr [esi + edi*4 + 8]
test ecx, ecx
je short loc_633986
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_633986:
mov dword ptr [esi + edi*4 + 8], 0
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
