.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__GetModuleHandleA@4:byte
public _check_managed_app
public loc_824548
public loc_82454b
public loc_82455e
public loc_82456c
public loc_82456f
.text segment byte public use32 'CODE'
_check_managed_app:
push 0
call dword ptr ds:[__imp__GetModuleHandleA@4]
cmp word ptr [eax], 05A4Dh
jne short loc_824548
mov ecx, dword ptr [eax + 03Ch]
add ecx, eax
cmp dword ptr [ecx], 04550h
jne short loc_824548
movzx eax, word ptr [ecx + 018h]
cmp eax, 010Bh
je short loc_82455e
cmp eax, 020Bh
je short loc_82454b
loc_824548:
xor eax, eax
ret
loc_82454b:
xor eax, eax
cmp dword ptr [ecx + 084h], 0Eh
jbe short loc_82456f
cmp dword ptr [ecx + 0F8h], eax
jmp short loc_82456c
loc_82455e:
xor eax, eax
cmp dword ptr [ecx + 074h], 0Eh
jbe short loc_82456f
cmp dword ptr [ecx + 0E8h], eax
loc_82456c:
setne al
loc_82456f:
ret
.text ends
end
