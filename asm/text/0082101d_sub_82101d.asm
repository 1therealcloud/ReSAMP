.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_820dbd:near
public sub_82101d
public loc_82104e
public loc_82105a
public loc_82106b
public loc_821086
public loc_821089
public loc_821090
public loc_8210a4
public loc_8210ac
public loc_8210b1
public loc_8210bb
public loc_8210c3
public loc_8210c6
.text segment byte public use32 'CODE'
sub_82101d:
push ebp
mov ebp, esp
push ecx
push ecx
db 08Bh,0Dh,03Ch,00h,040h,00h ; mov ecx, dword ptr [0x40003c]
cmp dword ptr [ecx + 04000E4h], 0
mov dword ptr [ebp - 4], 08007007Eh
je near ptr loc_8210c6
push ebx
mov ebx, dword ptr [ecx + 04000E0h]
push esi
mov eax, 0400000h
push edi
add ebx, eax
jmp short loc_821089
loc_82104e:
lea ecx, [ecx + 0400000h]
mov dword ptr [ebp - 8], ecx
lea esi, [ecx + 1]
loc_82105a:
mov dl, byte ptr [ecx]
inc ecx
test dl, dl
jne short loc_82105a
mov edx, dword ptr [ebp + 8]
sub ecx, esi
mov edi, ecx
lea esi, [edx + 1]
loc_82106b:
mov cl, byte ptr [edx]
inc edx
test cl, cl
jne short loc_82106b
sub edx, esi
cmp edi, edx
jne short loc_821086
mov esi, dword ptr [ebp + 8]
mov ecx, edi
mov edi, dword ptr [ebp - 8]
xor edx, edx
repe cmpsb
je short loc_821090
loc_821086:
add ebx, 020h
loc_821089:
mov ecx, dword ptr [ebx + 4]
test ecx, ecx
jne short loc_82104e
loc_821090:
xor edx, edx
cmp dword ptr [ebx + 4], edx
je short loc_8210c3
mov esi, dword ptr [ebx + 0Ch]
add esi, eax
xor ecx, ecx
cmp dword ptr [esi], edx
mov eax, esi
je short loc_8210ac
loc_8210a4:
add eax, 4
inc ecx
cmp dword ptr [eax], edx
jne short loc_8210a4
loc_8210ac:
lea edi, [esi + ecx*4]
jmp short loc_8210bb
loc_8210b1:
push esi
push ebx
call near ptr sub_820dbd
add esi, 4
loc_8210bb:
cmp esi, edi
jb short loc_8210b1
and dword ptr [ebp - 4], 0
loc_8210c3:
pop edi
pop esi
pop ebx
loc_8210c6:
mov eax, dword ptr [ebp - 4]
leave
ret 4
.text ends
end
