.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CFileLoader8LoadLineEi:near
extern _ZN8CFileMgr8OpenFileEPKcS1_:near
extern _ZN8CFileMgr9CloseFileEi:near
extern _ZN9CPedStats13ms_apPedStatsE:byte
extern aDataPedstats_d:byte
extern aR:byte
extern aSFFDDDDFFDD:byte
extern sscanf:near
public _ZN9CPedStats12LoadPedStatsEv
public loc_5bb8c0
public loc_5bb930
public loc_5bb9c9
public loc_5bb9db
.text segment byte public use32 'CODE'
_ZN9CPedStats12LoadPedStatsEv:
sub esp, 048h
push ebx
push edi
push offset aR
push offset aDataPedstats_d
call near ptr _ZN8CFileMgr8OpenFileEPKcS1_
mov ebx, eax
push ebx
xor edi, edi
call near ptr _ZN11CFileLoader8LoadLineEi
add esp, 0Ch
test eax, eax
je near ptr loc_5bb9db
push esi
xor esi, esi
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_5bb8c0:
mov cl, byte ptr [eax]
cmp cl, 023h
je near ptr loc_5bb9c9
test cl, cl
je near ptr loc_5bb9c9
lea ecx, [esp + 030h]
push ecx
lea edx, [esp + 030h]
push edx
lea ecx, [esp + 030h]
push ecx
lea edx, [esp + 030h]
push edx
lea ecx, [esp + 030h]
push ecx
lea edx, [esp + 030h]
push edx
lea ecx, [esp + 030h]
push ecx
lea edx, [esp + 030h]
push edx
lea ecx, [esp + 030h]
push ecx
lea edx, [esp + 030h]
push edx
lea ecx, [esp + 05Ch]
push ecx
push offset aSFFDDDDFFDD
push eax
call near ptr sscanf
mov edx, dword ptr ds:[_ZN9CPedStats13ms_apPedStatsE]
mov dword ptr [esi + edx*1], edi
mov eax, dword ptr ds:[_ZN9CPedStats13ms_apPedStatsE]
add esp, 034h
lea ecx, [esp + 034h]
lea edx, [esi + eax*1 + 4]
mov edi, edi
loc_5bb930:
mov al, byte ptr [ecx]
inc ecx
mov byte ptr [edx], al
inc edx
test al, al
jne short loc_5bb930
mov ecx, dword ptr ds:[_ZN9CPedStats13ms_apPedStatsE]
fld dword ptr [esp + 0Ch]
fstp dword ptr [esi + ecx*1 + 01Ch]
mov edx, dword ptr ds:[_ZN9CPedStats13ms_apPedStatsE]
fld dword ptr [esp + 010h]
inc edi
fstp dword ptr [esi + edx*1 + 020h]
mov eax, dword ptr ds:[_ZN9CPedStats13ms_apPedStatsE]
mov cl, byte ptr [esp + 014h]
mov byte ptr [esi + eax*1 + 024h], cl
mov edx, dword ptr ds:[_ZN9CPedStats13ms_apPedStatsE]
mov al, byte ptr [esp + 018h]
mov byte ptr [esi + edx*1 + 025h], al
mov ecx, dword ptr ds:[_ZN9CPedStats13ms_apPedStatsE]
mov dl, byte ptr [esp + 01Ch]
mov byte ptr [esi + ecx*1 + 026h], dl
mov eax, dword ptr ds:[_ZN9CPedStats13ms_apPedStatsE]
mov cl, byte ptr [esp + 020h]
mov byte ptr [esi + eax*1 + 027h], cl
fld dword ptr [esp + 024h]
mov edx, dword ptr ds:[_ZN9CPedStats13ms_apPedStatsE]
fstp dword ptr [esi + edx*1 + 028h]
mov eax, dword ptr ds:[_ZN9CPedStats13ms_apPedStatsE]
fld dword ptr [esp + 028h]
add esi, 034h
fstp dword ptr [esi + eax*1 - 8]
mov ecx, dword ptr ds:[_ZN9CPedStats13ms_apPedStatsE]
mov dx, word ptr [esp + 02Ch]
mov word ptr [esi + ecx*1 - 4], dx
mov al, byte ptr [esp + 030h]
mov ecx, dword ptr ds:[_ZN9CPedStats13ms_apPedStatsE]
mov byte ptr [esi + ecx*1 - 2], al
loc_5bb9c9:
push ebx
call near ptr _ZN11CFileLoader8LoadLineEi
add esp, 4
test eax, eax
jne near ptr loc_5bb8c0
pop esi
loc_5bb9db:
push ebx
call near ptr _ZN8CFileMgr9CloseFileEi
add esp, 4
pop edi
pop ebx
add esp, 048h
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
