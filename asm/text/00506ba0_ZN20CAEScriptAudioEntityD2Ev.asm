.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CAESoundD2Ev:near
extern _ZTV14CAEAudioEntity:byte
extern _ZTV20CAEScriptAudioEntity:byte
extern _eh_handler_506ba0:near
public _ZN20CAEScriptAudioEntityD2Ev
.text segment byte public use32 'CODE'
_ZN20CAEScriptAudioEntityD2Ev:
push -1
push offset _eh_handler_506ba0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
mov dword ptr [esi], offset _ZTV20CAEScriptAudioEntity
lea ecx, [esi + 01A4h]
mov dword ptr [esp + 010h], 1
mov dword ptr [esi + 019Ch], offset _ZTV14CAEAudioEntity
call near ptr _ZN8CAESoundD2Ev
lea ecx, [esi + 011Ch]
mov byte ptr [esp + 010h], 0
mov dword ptr [esi + 0114h], offset _ZTV14CAEAudioEntity
call near ptr _ZN8CAESoundD2Ev
lea ecx, [esi + 8]
mov dword ptr [esp + 010h], 0FFFFFFFFh
mov dword ptr [esi], offset _ZTV14CAEAudioEntity
call near ptr _ZN8CAESoundD2Ev
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
.text ends
end
