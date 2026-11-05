.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _audioFileTypes:byte
extern _strrchr:near
extern strcasecmp:near
extern unk_8cbb30:byte
public _getAudioFileTypeByName
public loc_4f320a
public loc_4f3216
public loc_4f3239
.text segment byte public use32 'CODE'
_getAudioFileTypeByName:
mov eax, dword ptr [esp + 4]
push ebp
push 02Eh
push eax
call near ptr _strrchr
mov ebp, eax
add esp, 8
test ebp, ebp
jne short loc_4f320a
pop ebp
ret 4
loc_4f320a:
push ebx
push esi
push edi
xor ebx, ebx
mov edi, offset _audioFileTypes
xor esi, esi
loc_4f3216:
push ebp
push edi
call near ptr strcasecmp
add esp, 8
test eax, eax
je short loc_4f3239
add esi, 0Ch
inc ebx
add edi, 0Ch
cmp esi, 060h
jb short loc_4f3216
pop edi
pop esi
pop ebx
xor eax, eax
pop ebp
ret 4
loc_4f3239:
pop edi
pop esi
lea ecx, [ebx + ebx*2]
mov eax, dword ptr [ecx*4 + unk_8cbb30]
pop ebx
pop ebp
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
