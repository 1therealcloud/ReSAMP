.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_781ed0:near
extern unk_87af00:byte
public sub_7829a0
public loc_7829b9
public loc_7829c5
public loc_7829d1
public loc_7829dd
public loc_7829e9
public loc_7829f5
public loc_782a01
.text segment byte public use32 'CODE'
sub_7829a0:
push esi
push edi
mov esi, ecx
mov ecx, dword ptr [esi + 01Ch]
xor edi, edi
inc edi
test ecx, ecx
mov dword ptr [esi], offset unk_87af00
je short loc_7829b9
mov eax, dword ptr [ecx]
push edi
call dword ptr [eax]
loc_7829b9:
mov ecx, dword ptr [esi + 020h]
test ecx, ecx
je short loc_7829c5
mov eax, dword ptr [ecx]
push edi
call dword ptr [eax]
loc_7829c5:
mov ecx, dword ptr [esi + 024h]
test ecx, ecx
je short loc_7829d1
mov eax, dword ptr [ecx]
push edi
call dword ptr [eax]
loc_7829d1:
mov ecx, dword ptr [esi + 028h]
test ecx, ecx
je short loc_7829dd
mov eax, dword ptr [ecx]
push edi
call dword ptr [eax]
loc_7829dd:
mov ecx, dword ptr [esi + 02Ch]
test ecx, ecx
je short loc_7829e9
mov eax, dword ptr [ecx]
push edi
call dword ptr [eax]
loc_7829e9:
mov ecx, dword ptr [esi + 030h]
test ecx, ecx
je short loc_7829f5
mov eax, dword ptr [ecx]
push edi
call dword ptr [eax]
loc_7829f5:
mov ecx, dword ptr [esi + 034h]
test ecx, ecx
je short loc_782a01
mov eax, dword ptr [ecx]
push edi
call dword ptr [eax]
loc_782a01:
pop edi
mov ecx, esi
pop esi
jmp near ptr sub_781ed0
.text ends
end
