.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_66f6c0:near
public _sub_66FCD0
public loc_66fd15
.text segment byte public use32 'CODE'
_sub_66FCD0:
sub esp, 040h
mov edx, ecx
mov eax, dword ptr [edx + 0Ch]
push esi
mov esi, dword ptr [esp + 04Ch]
push edi
mov dword ptr [esp + 8], eax
xor eax, eax
mov ecx, 0Fh
lea edi, [esp + 0Ch]
rep stosd
lea ecx, [esp + 8]
push ecx
push esi
mov ecx, edx
call near ptr sub_66f6c0
mov ecx, dword ptr [esp + 04Ch]
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_66fd15
mov edx, dword ptr [eax + 038h]
pop edi
mov dword ptr [esi + 8], edx
pop esi
add esp, 040h
ret 8
loc_66fd15:
mov eax, dword ptr [ecx + 0Ch]
pop edi
mov dword ptr [esi + 8], eax
pop esi
add esp, 040h
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
