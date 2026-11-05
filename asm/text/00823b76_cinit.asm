.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __RTC_Terminate:near
extern ___xc_a:byte
extern ___xc_z:byte
extern ___xi_a:byte
extern ___xi_z:byte
extern _atexit:near
extern unk_8e2b74:byte
public _cinit
public loc_823b81
public loc_823b95
public loc_823ba1
public loc_823bac
public loc_823bc7
public loc_823bcf
public loc_823bd6
public loc_823bd8
.text segment byte public use32 'CODE'
_cinit:
mov eax, dword ptr ds:[unk_8e2b74]
test eax, eax
je short loc_823b81
call eax
loc_823b81:
push esi
push edi
mov ecx, offset ___xi_a
mov edi, offset ___xi_z
xor eax, eax
cmp ecx, edi
mov esi, ecx
jae short loc_823bac
loc_823b95:
test eax, eax
jne short loc_823bd8
mov ecx, dword ptr [esi]
test ecx, ecx
je short loc_823ba1
call ecx
loc_823ba1:
add esi, 4
cmp esi, edi
jb short loc_823b95
test eax, eax
jne short loc_823bd8
loc_823bac:
push offset __RTC_Terminate
call near ptr _atexit
mov esi, offset ___xc_a
mov eax, esi
mov edi, offset ___xc_z
cmp eax, edi
pop ecx
jae short loc_823bd6
loc_823bc7:
mov eax, dword ptr [esi]
test eax, eax
je short loc_823bcf
call eax
loc_823bcf:
add esi, 4
cmp esi, edi
jb short loc_823bc7
loc_823bd6:
xor eax, eax
loc_823bd8:
pop edi
pop esi
ret
.text ends
end
