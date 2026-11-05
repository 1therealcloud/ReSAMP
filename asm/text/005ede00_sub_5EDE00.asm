.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_5ed4b0:near
public _sub_5EDE00
public loc_5ede1b
public loc_5ede1f
public loc_5ede26
.text segment byte public use32 'CODE'
_sub_5EDE00:
mov edx, dword ptr [esp + 8]
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 4]
test ecx, ecx
push edi
je short loc_5ede1b
mov eax, dword ptr [esi + 8]
sub eax, ecx
sar eax, 2
test eax, eax
jne short loc_5ede1f
loc_5ede1b:
xor edi, edi
jmp short loc_5ede26
loc_5ede1f:
mov edi, edx
sub edi, ecx
sar edi, 2
loc_5ede26:
mov eax, dword ptr [esp + 014h]
push eax
push 1
push ecx
mov eax, esp
mov ecx, esi
mov dword ptr [eax], edx
call near ptr sub_5ed4b0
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
