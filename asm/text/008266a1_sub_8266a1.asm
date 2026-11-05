.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___doserrno:near
extern __dosmaperr:near
extern __errno:near
extern __imp__GetFileAttributesA@4:byte
extern __imp__GetLastError@0:byte
public sub_8266a1
public loc_8266bd
public loc_8266c1
public loc_8266e4
.text segment byte public use32 'CODE'
sub_8266a1:
push dword ptr [esp + 4]
call dword ptr ds:[__imp__GetFileAttributesA@4]
cmp eax, -1
jne short loc_8266c1
call dword ptr ds:[__imp__GetLastError@0]
push eax
call near ptr __dosmaperr
pop ecx
loc_8266bd:
or eax, 0FFFFFFFFh
ret
loc_8266c1:
test al, 1
je short loc_8266e4
test byte ptr [esp + 8], 2
je short loc_8266e4
call near ptr __errno
mov dword ptr [eax], 0Dh
call near ptr ___doserrno
mov dword ptr [eax], 5
jmp short loc_8266bd
loc_8266e4:
xor eax, eax
ret
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
