.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __CIpow:near
extern __ftol2:near
extern unk_86f990:byte
public _ZN17CVehicleAnimGroup8GetGroupEi
public loc_6e3b23
public loc_6e3b30
public loc_6e3b3d
public loc_6e3b4a
public loc_6e3b57
public loc_6e3b64
public loc_6e3b6e
public loc_6e3b78
public loc_6e3b82
public loc_6e3b8c
public loc_6e3b96
public loc_6e3ba0
public loc_6e3baa
public loc_6e3bb4
public loc_6e3bbe
public loc_6e3bc8
public loc_6e3bd2
public loc_6e3bdc
public loc_6e3be4
public loc_6e3c05
public loc_6e3c0c
public loc_6e3c58
.text segment byte public use32 'CODE'
_ZN17CVehicleAnimGroup8GetGroupEi:
mov eax, dword ptr [esp + 4]
add eax, 0FFFFFEA1h
cmp eax, 027h
push esi
mov esi, ecx
db 0Fh,087h,0CFh,00h,00h,00h ; ja 0x6e3be4
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x6e3c58]
dd offset loc_6e3c58
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x6e3c0c]
dd offset loc_6e3c0c
loc_6e3b23:
mov dword ptr [esp + 8], 0
jmp near ptr loc_6e3be4
loc_6e3b30:
mov dword ptr [esp + 8], 1
jmp near ptr loc_6e3be4
loc_6e3b3d:
mov dword ptr [esp + 8], 2
jmp near ptr loc_6e3be4
loc_6e3b4a:
mov dword ptr [esp + 8], 3
jmp near ptr loc_6e3be4
loc_6e3b57:
mov dword ptr [esp + 8], 4
jmp near ptr loc_6e3be4
loc_6e3b64:
mov dword ptr [esp + 8], 5
jmp short loc_6e3be4
loc_6e3b6e:
mov dword ptr [esp + 8], 6
jmp short loc_6e3be4
loc_6e3b78:
mov dword ptr [esp + 8], 7
jmp short loc_6e3be4
loc_6e3b82:
mov dword ptr [esp + 8], 8
jmp short loc_6e3be4
loc_6e3b8c:
mov dword ptr [esp + 8], 9
jmp short loc_6e3be4
loc_6e3b96:
mov dword ptr [esp + 8], 0Ah
jmp short loc_6e3be4
loc_6e3ba0:
mov dword ptr [esp + 8], 0Bh
jmp short loc_6e3be4
loc_6e3baa:
mov dword ptr [esp + 8], 0Ch
jmp short loc_6e3be4
loc_6e3bb4:
mov dword ptr [esp + 8], 0Dh
jmp short loc_6e3be4
loc_6e3bbe:
mov dword ptr [esp + 8], 0Eh
jmp short loc_6e3be4
loc_6e3bc8:
mov dword ptr [esp + 8], 0Fh
jmp short loc_6e3be4
loc_6e3bd2:
mov dword ptr [esp + 8], 010h
jmp short loc_6e3be4
loc_6e3bdc:
mov dword ptr [esp + 8], 011h
loc_6e3be4:
fld qword ptr ds:[unk_86f990]
fild dword ptr [esp + 8]
call near ptr __CIpow
call near ptr __ftol2
test dword ptr [esi + 4], eax
je short loc_6e3c05
movsx eax, byte ptr [esi + 1]
pop esi
ret 4
loc_6e3c05:
movsx eax, byte ptr [esi]
pop esi
ret 4
loc_6e3c0c:
dd offset loc_6e3b23
dd offset loc_6e3b30
dd offset loc_6e3b3d
dd offset loc_6e3b4a
dd offset loc_6e3b57
dd offset loc_6e3b64
dd offset loc_6e3b6e
dd offset loc_6e3b78
dd offset loc_6e3b82
dd offset loc_6e3b8c
dd offset loc_6e3b96
dd offset loc_6e3ba0
dd offset loc_6e3baa
dd offset loc_6e3bb4
dd offset loc_6e3bbe
dd offset loc_6e3bc8
dd offset loc_6e3bd2
dd offset loc_6e3bdc
dd offset loc_6e3be4
loc_6e3c58:
db 00h,00h,00h,00h,01h,01h,02h,02h,03h,03h,04h,04h,03h,05h,05h,05h
db 06h,06h,07h,07h,08h,08h,09h,09h,0Ah,0Ah,012h,0Bh,0Bh,0Ch,0Ch,0Dh
db 0Dh,0Eh,0Eh,0Fh,010h,010h,011h,011h
.text ends
end
