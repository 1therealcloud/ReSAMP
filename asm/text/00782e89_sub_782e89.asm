.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_781ed0:near
extern unk_87af20:byte
public sub_782e89
public loc_782e9f
public loc_782eac
public loc_782eb9
public loc_782ec6
public loc_782ed3
.text segment byte public use32 'CODE'
sub_782e89:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
mov dword ptr [esi], offset unk_87af20
je short loc_782e9f
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_782e9f:
mov ecx, dword ptr [esi + 018h]
test ecx, ecx
je short loc_782eac
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_782eac:
mov ecx, dword ptr [esi + 01Ch]
test ecx, ecx
je short loc_782eb9
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_782eb9:
mov ecx, dword ptr [esi + 020h]
test ecx, ecx
je short loc_782ec6
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_782ec6:
mov ecx, dword ptr [esi + 024h]
test ecx, ecx
je short loc_782ed3
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
loc_782ed3:
mov ecx, esi
pop esi
jmp near ptr sub_781ed0
.text ends
end
