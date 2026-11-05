.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __getbuf:near
public _ungetc
public loc_83377b
public loc_833788
public loc_833798
public loc_8337a9
public loc_8337ac
public loc_8337af
public loc_8337b1
.text segment byte public use32 'CODE'
_ungetc:
push ebx
mov ebx, dword ptr [esp + 8]
cmp ebx, -1
push esi
je short loc_8337a9
mov esi, dword ptr [esp + 010h]
mov eax, dword ptr [esi + 0Ch]
test al, 1
jne short loc_83377b
test al, al
jns short loc_8337a9
test al, 2
jne short loc_8337a9
loc_83377b:
cmp dword ptr [esi + 8], 0
jne short loc_833788
push esi
call near ptr __getbuf
pop ecx
loc_833788:
mov eax, dword ptr [esi]
cmp eax, dword ptr [esi + 8]
jne short loc_833798
cmp dword ptr [esi + 4], 0
jne short loc_8337a9
inc eax
mov dword ptr [esi], eax
loc_833798:
dec dword ptr [esi]
test byte ptr [esi + 0Ch], 040h
mov eax, dword ptr [esi]
je short loc_8337af
cmp byte ptr [eax], bl
je short loc_8337b1
inc eax
mov dword ptr [esi], eax
loc_8337a9:
or eax, 0FFFFFFFFh
loc_8337ac:
pop esi
pop ebx
ret
loc_8337af:
mov byte ptr [eax], bl
loc_8337b1:
mov eax, dword ptr [esi + 0Ch]
inc dword ptr [esi + 4]
and eax, 0FFFFFFEFh
or eax, 1
mov dword ptr [esi + 0Ch], eax
mov eax, ebx
and eax, 0FFh
jmp short loc_8337ac
.text ends
end
