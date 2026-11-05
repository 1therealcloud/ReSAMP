.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___doserrno:near
extern __dosmaperr:near
extern __errno:near
extern __imp__GetFileType@4:byte
extern __imp__GetLastError@0:byte
extern __set_osfhnd:near
extern __unlock_fhandle:near
extern sub_833e02:near
extern unk_c9c300:byte
public __open_osfhandle
public loc_833f5e
public loc_833f67
public loc_833f70
public loc_833f8f
public loc_833f99
public loc_833fa1
public loc_833fc5
public loc_833ff4
public loc_833ff5
.text segment byte public use32 'CODE'
__open_osfhandle:
push ebp
mov ebp, esp
push ebx
xor bl, bl
test byte ptr [ebp + 0Ch], 8
je short loc_833f5e
add bl, 020h
loc_833f5e:
test byte ptr [ebp + 0Dh], 040h
je short loc_833f67
or bl, 080h
loc_833f67:
test byte ptr [ebp + 0Ch], 080h
je short loc_833f70
or bl, 010h
loc_833f70:
push dword ptr [ebp + 8]
call dword ptr ds:[__imp__GetFileType@4]
test eax, eax
jne short loc_833f8f
call dword ptr ds:[__imp__GetLastError@0]
push eax
call near ptr __dosmaperr
pop ecx
or eax, 0FFFFFFFFh
jmp short loc_833ff5
loc_833f8f:
cmp eax, 2
jne short loc_833f99
or bl, 040h
jmp short loc_833fa1
loc_833f99:
cmp eax, 3
jne short loc_833fa1
or bl, 8
loc_833fa1:
push esi
call near ptr sub_833e02
mov esi, eax
cmp esi, -1
jne short loc_833fc5
call near ptr __errno
mov dword ptr [eax], 018h
call near ptr ___doserrno
and dword ptr [eax], 0
or eax, esi
jmp short loc_833ff4
loc_833fc5:
push dword ptr [ebp + 8]
push esi
call near ptr __set_osfhnd
mov ecx, esi
mov eax, esi
sar ecx, 5
mov ecx, dword ptr [ecx*4 + unk_c9c300]
and eax, 01Fh
lea eax, [eax + eax*8]
or bl, 1
push esi
mov byte ptr [ecx + eax*4 + 4], bl
call near ptr __unlock_fhandle
add esp, 0Ch
mov eax, esi
loc_833ff4:
pop esi
loc_833ff5:
pop ebx
pop ebp
ret
.text ends
end
