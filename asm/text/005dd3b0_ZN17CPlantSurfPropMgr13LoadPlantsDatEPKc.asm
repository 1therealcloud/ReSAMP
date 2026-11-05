.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CFileLoader8LoadLineEi:near
extern _ZN14SurfaceInfos_c20GetSurfaceIdFromNameEPc:near
extern _ZN17CPlantSurfPropMgr13m_SurfPropTabE:byte
extern _ZN17CPlantSurfPropMgr16m_SurfPropPtrTabE:byte
extern _ZN17CPlantSurfPropMgr25m_countSurfPropsAllocatedE:byte
extern _ZN8CFileMgr6SetDirEPKc:near
extern _ZN8CFileMgr8OpenFileEPKcS1_:near
extern _ZN8CFileMgr9CloseFileEi:near
extern _atof:near
extern _getSurfacePtr:near
extern _strtok:near
extern aData:byte
extern aR:byte
extern aTheEnd:byte
extern aUnknownSurface:byte
extern atoi:near
extern g_surfaceInfos:byte
extern gta_empty_string:byte
extern sprintf:near
extern unk_85a510:byte
extern unk_85a512:byte
public _ZN17CPlantSurfPropMgr13LoadPlantsDatEPKc
public loc_5dd400
public loc_5dd453
public loc_5dd45f
public loc_5dd4b8
public loc_5dd4bc
public loc_5dd4e7
public loc_5dd4f8
public loc_5dd50e
public loc_5dd51f
public loc_5dd52b
public loc_5dd53a
public loc_5dd54b
public loc_5dd55d
public loc_5dd56e
public loc_5dd57f
public loc_5dd590
public loc_5dd5a1
public loc_5dd5b2
public loc_5dd5c3
public loc_5dd5d4
public loc_5dd5e5
public loc_5dd5f6
public loc_5dd607
public loc_5dd618
public loc_5dd629
public loc_5dd63a
public loc_5dd652
public loc_5dd660
.text segment byte public use32 'CODE'
_ZN17CPlantSurfPropMgr13LoadPlantsDatEPKc:
sub esp, 090h
push ebx
push ebp
push esi
push edi
push offset aData
call near ptr _ZN8CFileMgr6SetDirEPKc
mov eax, dword ptr [esp + 0A8h]
push offset aR
push eax
call near ptr _ZN8CFileMgr8OpenFileEPKcS1_
mov ebx, eax
push offset gta_empty_string
mov dword ptr [esp + 02Ch], ebx
call near ptr _ZN8CFileMgr6SetDirEPKc
push ebx
mov dword ptr [esp + 028h], 0
call near ptr _ZN11CFileLoader8LoadLineEi
add esp, 014h
test eax, eax
db 0Fh,084h,0F9h,00h,00h,00h ; je 0x5dd4f8
nop
loc_5dd400:
inc dword ptr [esp + 014h]
mov edi, offset aTheEnd
mov esi, eax
mov ecx, 9
xor edx, edx
repe cmpsb
db 0Fh,084h,0DEh,00h,00h,00h ; je 0x5dd4f8
cmp byte ptr [eax], 03Bh
db 0Fh,084h,0C4h,00h,00h,00h ; je 0x5dd4e7
mov cx, word ptr ds:[unk_85a510]
mov dl, byte ptr ds:[unk_85a512]
mov word ptr [esp + 010h], cx
lea ecx, [esp + 010h]
push ecx
xor ebx, ebx
push eax
mov dword ptr [esp + 020h], ebx
mov byte ptr [esp + 01Ah], dl
call near ptr _strtok
add esp, 8
xor ebp, ebp
mov esi, eax
xor edi, edi
loc_5dd453:
cmp ebx, 011h
db 077h,064h ; ja 0x5dd4bc
db 0FFh,024h,09Dh ; jmp dword ptr [ebx*4 + 0x5dd660]
dd offset loc_5dd660
loc_5dd45f:
push esi
mov ecx, offset g_surfaceInfos
call near ptr _ZN14SurfaceInfos_c20GetSurfaceIdFromNameEPc
mov ebx, eax
test bx, bx
je near ptr loc_5dd63a
push ebx
call near ptr _getSurfacePtr
mov ebp, eax
add esp, 4
test ebp, ebp
jne short loc_5dd4b8
mov ecx, dword ptr ds:[_ZN17CPlantSurfPropMgr25m_countSurfPropsAllocatedE]
cmp ecx, 039h
jae near ptr loc_5dd652
mov eax, ecx
imul eax, eax, 07Ch
add eax, offset _ZN17CPlantSurfPropMgr13m_SurfPropTabE
movzx edx, bx
inc ecx
test eax, eax
mov dword ptr ds:[_ZN17CPlantSurfPropMgr25m_countSurfPropsAllocatedE], ecx
mov dword ptr [edx*4 + _ZN17CPlantSurfPropMgr16m_SurfPropPtrTabE], eax
mov ebp, eax
je near ptr loc_5dd652
loc_5dd4b8:
mov ebx, dword ptr [esp + 018h]
loc_5dd4bc:
lea ecx, [esp + 010h]
push ecx
push 0
call near ptr _strtok
add esp, 8
mov esi, eax
inc ebx
test esi, esi
mov dword ptr [esp + 018h], ebx
db 0Fh,085h,079h,0FFh,0FFh,0FFh ; jne 0x5dd453
cmp ebx, 012h
jb near ptr loc_5dd652
mov ebx, dword ptr [esp + 01Ch]
loc_5dd4e7:
push ebx
call near ptr _ZN11CFileLoader8LoadLineEi
add esp, 4
test eax, eax
db 0Fh,085h,08h,0FFh,0FFh,0FFh ; jne 0x5dd400
loc_5dd4f8:
push ebx
call near ptr _ZN8CFileMgr9CloseFileEi
add esp, 4
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
add esp, 090h
ret
loc_5dd50e:
push esi
call near ptr atoi
add esp, 4
db 066h,03Dh,02h,00h ; cmp ax, 2
jbe short loc_5dd51f
xor eax, eax
loc_5dd51f:
movzx eax, ax
lea eax, [eax + eax*4]
lea edi, [ebp + eax*8 + 4]
jmp short loc_5dd4bc
loc_5dd52b:
push esi
call near ptr atoi
add esp, 4
mov word ptr [ebp], ax
jmp short loc_5dd4bc
loc_5dd53a:
push esi
call near ptr atoi
add esp, 4
mov word ptr [edi], ax
jmp near ptr loc_5dd4bc
loc_5dd54b:
push esi
call near ptr atoi
add esp, 4
mov word ptr [edi + 2], ax
jmp near ptr loc_5dd4bc
loc_5dd55d:
push esi
call near ptr atoi
add esp, 4
mov byte ptr [edi + 4], al
jmp near ptr loc_5dd4bc
loc_5dd56e:
push esi
call near ptr atoi
add esp, 4
mov byte ptr [edi + 5], al
jmp near ptr loc_5dd4bc
loc_5dd57f:
push esi
call near ptr atoi
add esp, 4
mov byte ptr [edi + 6], al
jmp near ptr loc_5dd4bc
loc_5dd590:
push esi
call near ptr atoi
add esp, 4
mov byte ptr [edi + 8], al
jmp near ptr loc_5dd4bc
loc_5dd5a1:
push esi
call near ptr atoi
add esp, 4
mov byte ptr [edi + 9], al
jmp near ptr loc_5dd4bc
loc_5dd5b2:
push esi
call near ptr atoi
add esp, 4
mov byte ptr [edi + 7], al
jmp near ptr loc_5dd4bc
loc_5dd5c3:
push esi
call near ptr _atof
fstp dword ptr [edi + 0Ch]
add esp, 4
jmp near ptr loc_5dd4bc
loc_5dd5d4:
push esi
call near ptr _atof
fstp dword ptr [edi + 010h]
add esp, 4
jmp near ptr loc_5dd4bc
loc_5dd5e5:
push esi
call near ptr _atof
fstp dword ptr [edi + 014h]
add esp, 4
jmp near ptr loc_5dd4bc
loc_5dd5f6:
push esi
call near ptr _atof
fstp dword ptr [edi + 018h]
add esp, 4
jmp near ptr loc_5dd4bc
loc_5dd607:
push esi
call near ptr _atof
fstp dword ptr [edi + 020h]
add esp, 4
jmp near ptr loc_5dd4bc
loc_5dd618:
push esi
call near ptr _atof
fstp dword ptr [edi + 024h]
add esp, 4
jmp near ptr loc_5dd4bc
loc_5dd629:
push esi
call near ptr _atof
fstp dword ptr [edi + 01Ch]
add esp, 4
jmp near ptr loc_5dd4bc
loc_5dd63a:
mov edx, dword ptr [esp + 014h]
push edx
push esi
lea eax, [esp + 028h]
push offset aUnknownSurface
push eax
call near ptr sprintf
add esp, 010h
loc_5dd652:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
add esp, 090h
ret
nop
loc_5dd660:
dd offset loc_5dd45f
dd offset loc_5dd50e
dd offset loc_5dd52b
dd offset loc_5dd53a
dd offset loc_5dd54b
dd offset loc_5dd55d
dd offset loc_5dd56e
dd offset loc_5dd57f
dd offset loc_5dd590
dd offset loc_5dd5a1
dd offset loc_5dd5b2
dd offset loc_5dd5c3
dd offset loc_5dd5d4
dd offset loc_5dd5e5
dd offset loc_5dd5f6
dd offset loc_5dd607
dd offset loc_5dd618
dd offset loc_5dd629
nop
nop
nop
nop
nop
nop
nop
nop
.text ends
end
