.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _HeapAllocFrom
public loc_809cae
public loc_809cc3
public loc_809ced
.text segment byte public use32 'CODE'
_HeapAllocFrom:
mov edx, dword ptr [esp + 8]
push esi
push edi
mov edi, dword ptr [esp + 014h]
mov esi, dword ptr [edx]
sub esi, edi
cmp esi, 0100h
jae short loc_809cc3
mov esi, dword ptr [esp + 0Ch]
mov edi, dword ptr [edx + 4]
push ebx
mov eax, dword ptr [esi + 014h]
mov ecx, dword ptr [esi + 0Ch]
lea ebx, [ecx + eax*8 - 8]
cmp ebx, edx
je short loc_809cae
mov ebx, dword ptr [ecx + eax*8 - 8]
mov dword ptr [edx], ebx
mov eax, dword ptr [ecx + eax*8 - 4]
mov ecx, eax
mov dword ptr [edx + 4], eax
mov dword ptr [ecx + 0Ch], edx
loc_809cae:
mov eax, dword ptr [esi + 014h]
pop ebx
dec eax
mov dword ptr [esi + 014h], eax
mov dword ptr [edi + 0Ch], 0
lea eax, [edi + 020h]
pop edi
pop esi
ret
loc_809cc3:
mov ecx, dword ptr [edx + 4]
add esi, -020h
mov dword ptr [ecx + edi*1 + 028h], esi
mov dword ptr [ecx + edi*1 + 020h], ecx
mov esi, dword ptr [ecx + 4]
lea eax, [ecx + edi*1 + 020h]
mov dword ptr [eax + 4], esi
mov dword ptr [eax + 0Ch], edx
mov dword ptr [ecx + 8], edi
mov dword ptr [ecx + 4], eax
mov esi, dword ptr [eax + 4]
test esi, esi
je short loc_809ced
mov dword ptr [esi], eax
loc_809ced:
mov dword ptr [edx + 4], eax
mov eax, dword ptr [eax + 8]
mov dword ptr [edx], eax
pop edi
mov dword ptr [ecx + 0Ch], 0
lea eax, [ecx + 020h]
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
