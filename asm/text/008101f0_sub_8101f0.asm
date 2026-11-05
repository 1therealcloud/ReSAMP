.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rwResHeapAlloc:near
extern sub_810040:near
extern sub_810140:near
public sub_8101f0
public loc_81022b
public loc_810231
public loc_810238
public loc_810254
public loc_81026c
public loc_81027e
public loc_81028e
public loc_81029f
public loc_8102ce
public loc_8102db
public loc_8102e7
public loc_810307
public loc_810312
public loc_81031b
.text segment byte public use32 'CODE'
sub_8101f0:
mov eax, dword ptr [esp + 8]
push ebx
mov ebx, dword ptr [esp + 8]
push ebp
push esi
lea edx, [eax + 01Fh]
mov eax, dword ptr [ebx - 014h]
lea esi, [ebx - 020h]
and edx, 0FFFFFFE0h
push edi
cmp edx, eax
ja short loc_810238
lea ecx, [edx + 040h]
cmp eax, ecx
jbe short loc_810231
mov edi, dword ptr [esi]
push edx
push esi
call near ptr sub_810140
mov eax, dword ptr [edi + 4]
add esp, 8
test eax, eax
je short loc_81022b
cmp dword ptr [esi + 4], eax
jae short loc_810231
loc_81022b:
mov edx, dword ptr [esi + 4]
mov dword ptr [edi + 4], edx
loc_810231:
pop edi
pop esi
mov eax, ebx
pop ebp
pop ebx
ret
loc_810238:
mov ebp, dword ptr [esi + 4]
mov edi, edx
sub edi, eax
xor ecx, ecx
test ebp, ebp
je short loc_810254
mov eax, dword ptr [ebp + 010h]
not eax
test al, 1
je short loc_810254
mov ecx, dword ptr [ebp + 0Ch]
add ecx, 020h
loc_810254:
cmp ecx, edi
jb near ptr loc_8102e7
mov ebx, dword ptr [esi]
lea eax, [edi + 040h]
cmp eax, ecx
jb short loc_81029f
cmp ebp, dword ptr [ebx + 4]
jne short loc_81027e
mov dl, 1
loc_81026c:
mov eax, dword ptr [ebx + 4]
mov eax, dword ptr [eax + 4]
test eax, eax
mov dword ptr [ebx + 4], eax
je short loc_81027e
test byte ptr [eax + 010h], dl
jne short loc_81026c
loc_81027e:
mov edx, dword ptr [esi + 4]
mov eax, dword ptr [edx + 4]
test eax, eax
mov dword ptr [esi + 4], eax
je short loc_81028e
mov dword ptr [eax + 8], esi
loc_81028e:
mov eax, dword ptr [esi + 0Ch]
pop edi
add eax, ecx
mov dword ptr [esi + 0Ch], eax
mov eax, dword ptr [esp + 010h]
pop esi
pop ebp
pop ebx
ret
loc_81029f:
mov eax, dword ptr [esp + 014h]
mov ebp, dword ptr [ebp + 4]
sub ecx, edi
add eax, edx
sub ecx, 020h
mov dword ptr [eax + 4], ebp
mov dword ptr [eax + 8], esi
mov dword ptr [eax + 0Ch], ecx
mov ecx, dword ptr [esi]
mov dword ptr [eax], ecx
mov dword ptr [eax + 010h], 0
mov ecx, dword ptr [esi + 4]
mov edi, dword ptr [ebx + 4]
cmp ecx, edi
jne short loc_8102ce
mov dword ptr [ebx + 4], eax
loc_8102ce:
mov dword ptr [esi + 4], eax
mov ecx, dword ptr [eax + 4]
test ecx, ecx
je short loc_8102db
mov dword ptr [ecx + 8], eax
loc_8102db:
mov eax, dword ptr [esp + 014h]
mov dword ptr [esi + 0Ch], edx
pop edi
pop esi
pop ebp
pop ebx
ret
loc_8102e7:
push edx
mov edx, dword ptr [esi]
push edx
call near ptr __rwResHeapAlloc
mov edi, eax
add esp, 8
test edi, edi
je short loc_81031b
mov esi, dword ptr [esi + 0Ch]
mov eax, ebx
shr esi, 2
je short loc_810312
mov ecx, edi
sub ecx, ebx
loc_810307:
mov edx, dword ptr [eax]
mov dword ptr [ecx + eax*1], edx
add eax, 4
dec esi
jne short loc_810307
loc_810312:
push ebx
call near ptr sub_810040
add esp, 4
loc_81031b:
mov eax, edi
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
