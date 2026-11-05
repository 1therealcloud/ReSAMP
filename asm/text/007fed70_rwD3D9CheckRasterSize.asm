.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9bf3c:byte
extern unk_c9bf58:byte
extern unk_c9bf5c:byte
public __rwD3D9CheckRasterSize
public loc_7fed7f
public loc_7fed8f
public loc_7fedad
public loc_7fedb2
public loc_7fedc4
public loc_7fedcb
public loc_7fede2
public loc_7fede7
public loc_7fedf9
public loc_7fedfe
public loc_7fee07
public loc_7fee1c
public loc_7fee1e
.text segment byte public use32 'CODE'
__rwD3D9CheckRasterSize:
mov edx, dword ptr [esp + 4]
mov eax, dword ptr ds:[unk_c9bf58]
cmp dword ptr [edx], eax
jle short loc_7fed7f
mov dword ptr [edx], eax
loc_7fed7f:
mov eax, dword ptr ds:[unk_c9bf5c]
push esi
mov esi, dword ptr [esp + 0Ch]
cmp dword ptr [esi], eax
jle short loc_7fed8f
mov dword ptr [esi], eax
loc_7fed8f:
mov eax, dword ptr [esp + 010h]
test al, 7
je short loc_7fedcb
test ah, ah
jns short loc_7fedcb
test byte ptr ds:[unk_c9bf3c], 2
je short loc_7fee07
mov eax, dword ptr [edx]
or ecx, 0FFFFFFFFh
test eax, eax
je short loc_7fedb2
loc_7fedad:
inc ecx
sar eax, 1
jne short loc_7fedad
loc_7fedb2:
mov eax, 1
shl eax, cl
or ecx, 0FFFFFFFFh
mov dword ptr [edx], eax
mov eax, dword ptr [esi]
test eax, eax
je short loc_7fedfe
loc_7fedc4:
inc ecx
sar eax, 1
jne short loc_7fedc4
jmp short loc_7fedfe
loc_7fedcb:
mov eax, dword ptr ds:[unk_c9bf3c]
test al, 2
je short loc_7fee07
test ah, 1
jne short loc_7fee07
mov eax, dword ptr [edx]
or ecx, 0FFFFFFFFh
test eax, eax
je short loc_7fede7
loc_7fede2:
inc ecx
sar eax, 1
jne short loc_7fede2
loc_7fede7:
mov eax, 1
shl eax, cl
or ecx, 0FFFFFFFFh
mov dword ptr [edx], eax
mov eax, dword ptr [esi]
test eax, eax
je short loc_7fedfe
loc_7fedf9:
inc ecx
sar eax, 1
jne short loc_7fedf9
loc_7fedfe:
mov eax, 1
shl eax, cl
mov dword ptr [esi], eax
loc_7fee07:
test byte ptr ds:[unk_c9bf3c], 020h
je short loc_7fee1e
mov eax, dword ptr [edx]
mov ecx, dword ptr [esi]
cmp eax, ecx
jge short loc_7fee1c
mov dword ptr [esi], eax
pop esi
ret
loc_7fee1c:
mov dword ptr [edx], ecx
loc_7fee1e:
pop esi
ret
.text ends
end
