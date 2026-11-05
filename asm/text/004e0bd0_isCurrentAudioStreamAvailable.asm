.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern String2:byte
extern _ZN8CFileMgr8OpenFileEPKcS1_:near
extern _ZN8CFileMgr9CloseFileEi:near
extern __imp__lstrcatA@8:byte
extern __imp__lstrcpyA@8:byte
extern _getDvdGamePath:near
extern aR:byte
public _isCurrentAudioStreamAvailable
public loc_4e0c3e
.text segment byte public use32 'CODE'
_isCurrentAudioStreamAvailable:
sub esp, 0104h
push esi
mov esi, ecx
call near ptr _getDvdGamePath
test eax, eax
mov dword ptr [esi + 018h], eax
je short loc_4e0c3e
push edi
push eax
lea eax, [esp + 0Ch]
push eax
call dword ptr ds:[__imp__lstrcpyA@8]
mov edi, dword ptr ds:[__imp__lstrcatA@8]
push offset String2
lea ecx, [esp + 0Ch]
push ecx
call edi
mov edx, dword ptr [esi + 010h]
push edx
lea eax, [esp + 0Ch]
push eax
call edi
lea ecx, [esp + 8]
push offset aR
push ecx
call near ptr _ZN8CFileMgr8OpenFileEPKcS1_
add esp, 8
test eax, eax
pop edi
jle short loc_4e0c3e
push eax
mov byte ptr [esi + 014h], 1
call near ptr _ZN8CFileMgr9CloseFileEi
mov al, byte ptr [esi + 014h]
add esp, 4
pop esi
add esp, 0104h
ret
loc_4e0c3e:
mov byte ptr [esi + 014h], 0
mov al, byte ptr [esi + 014h]
pop esi
add esp, 0104h
ret
db 090h,090h,090h
.text ends
end
