.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern _Znwj:near
extern _fclose:near
extern _fgetc:near
extern _fopen:near
extern aBugstar_cnf:byte
extern aR:byte
public _ZN10CBugstarPC14ReadConfigDataEv
public loc_509680
public loc_509682
public loc_5096b6
.text segment byte public use32 'CODE'
_ZN10CBugstarPC14ReadConfigDataEv:
push ecx
push ebx
push ebp
push edi
push 064h
mov ebp, ecx
call near ptr _Znwj
push offset aR
push offset aBugstar_cnf
mov edi, eax
call near ptr _fopen
mov ebx, eax
add esp, 0Ch
test ebx, ebx
je short loc_5096b6
mov dword ptr [esp + 0Ch], 4
push esi
loc_509680:
xor esi, esi
loc_509682:
push ebx
call near ptr _fgetc
add esp, 4
mov byte ptr [esi + edi*1], al
inc esi
cmp al, 0Ah
jne short loc_509682
mov byte ptr [esi + edi*1], 0
mov eax, dword ptr [ebp]
push edi
mov ecx, ebp
call dword ptr [eax + 010h]
dec dword ptr [esp + 010h]
jne short loc_509680
push ebx
call near ptr _fclose
push edi
call near ptr _ZdlPv
add esp, 8
pop esi
loc_5096b6:
pop edi
pop ebp
pop ebx
pop ecx
ret
db 090h,090h,090h,090h,090h
.text ends
end
