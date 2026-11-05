.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rpSkinD3D9CreatePlainPipe:near
extern unk_c978c4:byte
public __rpSkinPipelinesCreate
public loc_7c8999
public loc_7c899e
.text segment byte public use32 'CODE'
__rpSkinPipelinesCreate:
mov al, byte ptr [esp + 4]
push esi
test al, 1
mov esi, 1
je short loc_7c899e
call near ptr __rpSkinD3D9CreatePlainPipe
test eax, eax
jne short loc_7c8999
xor esi, esi
loc_7c8999:
mov dword ptr ds:[unk_c978c4], eax
loc_7c899e:
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
