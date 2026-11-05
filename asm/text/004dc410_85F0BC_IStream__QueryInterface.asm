.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern IID_IStream:byte
extern IID_IUnknown:byte
public _85F0BC_IStream__QueryInterface
public loc_4dc444
.text segment byte public use32 'CODE'
_85F0BC_IStream__QueryInterface:
mov eax, dword ptr [esp + 8]
push esi
push edi
mov ecx, 4
mov edi, eax
mov esi, offset IID_IUnknown
xor edx, edx
repe cmpsd
je short loc_4dc444
mov edi, eax
mov ecx, 4
mov esi, offset IID_IStream
xor eax, eax
repe cmpsd
je short loc_4dc444
pop edi
mov eax, 080004002h
pop esi
ret 0Ch
loc_4dc444:
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 014h]
mov dword ptr [ecx], eax
mov edx, dword ptr [eax]
push eax
call dword ptr [edx + 4]
pop edi
xor eax, eax
pop esi
ret 0Ch
db 090h,090h,090h,090h,090h
.text ends
end
