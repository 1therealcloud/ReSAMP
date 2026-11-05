.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_5f1890:near
extern sub_66f6c0:near
public _sub_66FD30
public loc_66fd6c
public loc_66fd6f
.text segment byte public use32 'CODE'
_sub_66FD30:
sub esp, 054h
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0Ch]
push edi
mov dword ptr [esp + 01Ch], eax
xor eax, eax
mov ecx, 0Fh
lea edi, [esp + 020h]
rep stosd
lea ecx, [esp + 01Ch]
push ecx
lea edx, [esp + 0Ch]
push edx
mov ecx, esi
call near ptr sub_66f6c0
mov ecx, dword ptr [esp + 060h]
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_66fd6c
add eax, 030h
jmp short loc_66fd6f
loc_66fd6c:
lea eax, [ecx + 4]
loc_66fd6f:
mov eax, dword ptr [eax + 8]
lea edx, [esi + 02Ch]
push edx
mov dword ptr [esp + 014h], eax
lea eax, [esi + 038h]
push eax
lea edx, [esi + 020h]
push edx
add esi, 014h
push esi
lea eax, [esp + 018h]
push eax
push ecx
call near ptr sub_5f1890
add esp, 018h
pop edi
pop esi
add esp, 054h
ret 4
db 090h,090h,090h,090h
.text ends
end
