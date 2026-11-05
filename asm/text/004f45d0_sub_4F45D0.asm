.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_4f4320:near
public _sub_4F45D0
public loc_4f45eb
public loc_4f45ef
public loc_4f45f6
.text segment byte public use32 'CODE'
_sub_4F45D0:
mov edx, dword ptr [esp + 8]
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 4]
test ecx, ecx
push edi
je short loc_4f45eb
mov eax, dword ptr [esi + 8]
sub eax, ecx
sar eax, 2
test eax, eax
jne short loc_4f45ef
loc_4f45eb:
xor edi, edi
jmp short loc_4f45f6
loc_4f45ef:
mov edi, edx
sub edi, ecx
sar edi, 2
loc_4f45f6:
mov eax, dword ptr [esp + 014h]
push eax
push 1
push ecx
mov eax, esp
mov ecx, esi
mov dword ptr [eax], edx
call near ptr sub_4f4320
mov ecx, dword ptr [esi + 4]
mov eax, dword ptr [esp + 0Ch]
lea edx, [ecx + edi*4]
pop edi
mov dword ptr [eax], edx
pop esi
ret 0Ch
db 090h,090h,090h,090h,090h,090h
.text ends
end
