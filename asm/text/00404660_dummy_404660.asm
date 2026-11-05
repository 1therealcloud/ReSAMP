.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_4042d0:near
public dummy_404660
public loc_404685
.text segment byte public use32 'CODE'
dummy_404660:
push esi
mov esi, dword ptr [esp + 0Ch]
mov al, byte ptr [esi + 02Ch]
test al, al
je short loc_404685
mov eax, dword ptr [esp + 8]
push 0C30C0000h
push eax
mov ecx, esi
call near ptr sub_4042d0
test al, al
je short loc_404685
mov byte ptr [esi + 02Eh], 1
loc_404685:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
