.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpGeometryLock:near
extern _Z16RpGeometryUnlockP10RpGeometry:near
public setGeometryPreLitLum_
public loc_5dd1e9
public loc_5dd20c
.text segment byte public use32 'CODE'
setGeometryPreLitLum_:
test byte ptr [esi + 8], 8
jne short loc_5dd1e9
xor al, al
ret
loc_5dd1e9:
push edi
push 0FFFh
push esi
call near ptr _RpGeometryLock
mov edi, dword ptr [esi + 030h]
add esp, 8
test edi, edi
je short loc_5dd20c
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
jle short loc_5dd20c
mov eax, dword ptr [esp + 8]
rep stosd
loc_5dd20c:
push esi
call near ptr _Z16RpGeometryUnlockP10RpGeometry
add esp, 4
mov al, 1
pop edi
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
