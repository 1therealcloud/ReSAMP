.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CFileLoader8LoadLineEi:near
extern _ZN14SurfaceInfos_c20GetSurfaceIdFromNameEPc:near
extern _ZN8CFileMgr8OpenFileEPKcS1_:near
extern _ZN8CFileMgr9CloseFileEi:near
extern aDataSurfaud_da:byte
extern aR:byte
extern aSDDDDDDDDD:byte
extern sscanf:near
public _ZN14SurfaceInfos_c21LoadSurfaceAudioInfosEv
public loc_55f2e0
public loc_55f3f8
public loc_55f409
.text segment byte public use32 'CODE'
_ZN14SurfaceInfos_c21LoadSurfaceAudioInfosEv:
sub esp, 064h
push esi
push edi
push offset aR
push offset aDataSurfaud_da
mov esi, ecx
call near ptr _ZN8CFileMgr8OpenFileEPKcS1_
mov edi, eax
push edi
call near ptr _ZN11CFileLoader8LoadLineEi
add esp, 0Ch
test eax, eax
je near ptr loc_55f409
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_55f2e0:
mov cl, byte ptr [eax]
cmp cl, 023h
je near ptr loc_55f3f8
test cl, cl
je near ptr loc_55f3f8
lea ecx, [esp + 028h]
push ecx
lea edx, [esp + 028h]
push edx
lea ecx, [esp + 028h]
push ecx
lea edx, [esp + 028h]
push edx
lea ecx, [esp + 028h]
push ecx
lea edx, [esp + 028h]
push edx
lea ecx, [esp + 028h]
push ecx
lea edx, [esp + 028h]
push edx
lea ecx, [esp + 028h]
push ecx
lea edx, [esp + 050h]
push edx
push offset aSDDDDDDDDD
push eax
call near ptr sscanf
add esp, 030h
lea eax, [esp + 02Ch]
push eax
mov ecx, esi
call near ptr _ZN14SurfaceInfos_c20GetSurfaceIdFromNameEPc
mov edx, dword ptr [esp + 8]
shl edx, 0Ah
lea ecx, [eax + eax*2]
lea eax, [esi + ecx*4 + 098h]
mov ecx, dword ptr [eax]
xor edx, ecx
and edx, 0400h
xor ecx, edx
mov dword ptr [eax], ecx
mov edx, ecx
mov ecx, dword ptr [esp + 0Ch]
shl ecx, 0Bh
xor ecx, edx
and ecx, 0800h
xor ecx, edx
mov dword ptr [eax], ecx
mov edx, dword ptr [esp + 010h]
shl edx, 0Ch
xor edx, ecx
and edx, 01000h
xor edx, ecx
mov dword ptr [eax], edx
mov ecx, dword ptr [esp + 014h]
shl ecx, 0Dh
xor ecx, edx
and ecx, 02000h
xor ecx, edx
mov dword ptr [eax], ecx
mov edx, dword ptr [esp + 018h]
shl edx, 0Eh
xor edx, ecx
and edx, 04000h
xor edx, ecx
mov dword ptr [eax], edx
mov ecx, dword ptr [esp + 01Ch]
shl ecx, 0Fh
xor ecx, edx
and ecx, 08000h
xor ecx, edx
mov dword ptr [eax], ecx
mov edx, dword ptr [esp + 020h]
shl edx, 010h
xor edx, ecx
and edx, 010000h
xor edx, ecx
mov dword ptr [eax], edx
mov ecx, dword ptr [esp + 024h]
shl ecx, 011h
xor ecx, edx
and ecx, 020000h
xor ecx, edx
mov dword ptr [eax], ecx
mov edx, dword ptr [esp + 028h]
shl edx, 012h
xor edx, ecx
and edx, 040000h
xor edx, ecx
mov dword ptr [eax], edx
loc_55f3f8:
push edi
call near ptr _ZN11CFileLoader8LoadLineEi
add esp, 4
test eax, eax
jne near ptr loc_55f2e0
loc_55f409:
push edi
call near ptr _ZN8CFileMgr9CloseFileEi
add esp, 4
pop edi
pop esi
add esp, 064h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
