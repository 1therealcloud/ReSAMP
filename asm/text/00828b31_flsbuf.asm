.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __getbuf:near
extern __isatty:near
extern __lseek:near
extern sub_82b867:near
extern unk_8e2c50:byte
extern unk_8e2c70:byte
extern unk_8e3450:byte
extern unk_c9c300:byte
public __flsbuf
public loc_828b6a
public loc_828b94
public loc_828b9f
public loc_828ba6
public loc_828bd3
public loc_828bf1
public loc_828bf6
public loc_828c06
public loc_828c09
public loc_828c13
public loc_828c27
public loc_828c33
public loc_828c3d
public loc_828c43
public loc_828c46
.text segment byte public use32 'CODE'
__flsbuf:
push ebp
mov ebp, esp
push ebx
push esi
mov esi, dword ptr [ebp + 0Ch]
mov eax, dword ptr [esi + 0Ch]
test al, 082h
mov ebx, dword ptr [esi + 010h]
je near ptr loc_828c3d
test al, 040h
jne near ptr loc_828c3d
test al, 1
je short loc_828b6a
and dword ptr [esi + 4], 0
test al, 010h
je near ptr loc_828c3d
mov ecx, dword ptr [esi + 8]
and eax, 0FFFFFFFEh
mov dword ptr [esi], ecx
mov dword ptr [esi + 0Ch], eax
loc_828b6a:
mov eax, dword ptr [esi + 0Ch]
and dword ptr [esi + 4], 0
and dword ptr [ebp + 0Ch], 0
and eax, 0FFFFFFEFh
or eax, 2
test ax, 010Ch
mov dword ptr [esi + 0Ch], eax
jne short loc_828ba6
cmp esi, offset unk_8e2c50
je short loc_828b94
cmp esi, offset unk_8e2c70
jne short loc_828b9f
loc_828b94:
push ebx
call near ptr __isatty
test eax, eax
pop ecx
jne short loc_828ba6
loc_828b9f:
push esi
call near ptr __getbuf
pop ecx
loc_828ba6:
test word ptr [esi + 0Ch], 0108h
push edi
je short loc_828c13
mov eax, dword ptr [esi + 8]
mov edi, dword ptr [esi]
lea ecx, [eax + 1]
mov dword ptr [esi], ecx
mov ecx, dword ptr [esi + 018h]
sub edi, eax
dec ecx
test edi, edi
mov dword ptr [esi + 4], ecx
jle short loc_828bd3
push edi
push eax
push ebx
call near ptr sub_82b867
mov dword ptr [ebp + 0Ch], eax
jmp short loc_828c06
loc_828bd3:
cmp ebx, -1
je short loc_828bf1
mov ecx, ebx
sar ecx, 5
mov ecx, dword ptr [ecx*4 + unk_c9c300]
mov eax, ebx
and eax, 01Fh
lea eax, [eax + eax*8]
lea eax, [ecx + eax*4]
jmp short loc_828bf6
loc_828bf1:
mov eax, offset unk_8e3450
loc_828bf6:
test byte ptr [eax + 4], 020h
je short loc_828c09
push 2
push 0
push ebx
call near ptr __lseek
loc_828c06:
add esp, 0Ch
loc_828c09:
mov eax, dword ptr [esi + 8]
mov cl, byte ptr [ebp + 8]
mov byte ptr [eax], cl
jmp short loc_828c27
loc_828c13:
xor edi, edi
inc edi
push edi
lea eax, [ebp + 8]
push eax
push ebx
call near ptr sub_82b867
add esp, 0Ch
mov dword ptr [ebp + 0Ch], eax
loc_828c27:
cmp dword ptr [ebp + 0Ch], edi
pop edi
je short loc_828c33
or dword ptr [esi + 0Ch], 020h
jmp short loc_828c43
loc_828c33:
mov eax, dword ptr [ebp + 8]
and eax, 0FFh
jmp short loc_828c46
loc_828c3d:
or eax, 020h
mov dword ptr [esi + 0Ch], eax
loc_828c43:
or eax, 0FFFFFFFFh
loc_828c46:
pop esi
pop ebx
pop ebp
ret
.text ends
end
