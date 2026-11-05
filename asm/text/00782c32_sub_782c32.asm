.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern sub_781ed0:near
extern unk_87af10:byte
public sub_782c32
public loc_782c48
public loc_782c55
public loc_782c62
public loc_782c6f
public loc_782c7c
.text segment byte public use32 'CODE'
sub_782c32:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 020h]
test ecx, ecx
mov dword ptr [esi], offset unk_87af10
je short loc_782c48
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_782c48:
mov ecx, dword ptr [esi + 024h]
test ecx, ecx
je short loc_782c55
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_782c55:
mov ecx, dword ptr [esi + 028h]
test ecx, ecx
je short loc_782c62
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_782c62:
mov ecx, dword ptr [esi + 02Ch]
test ecx, ecx
je short loc_782c6f
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_782c6f:
mov ecx, dword ptr [esi + 030h]
test ecx, ecx
je short loc_782c7c
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_782c7c:
push dword ptr [esi + 038h]
call near ptr _ZdlPv
pop ecx
mov ecx, esi
pop esi
jmp near ptr sub_781ed0
.text ends
end
