.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CAEScriptAudioEntityD2Ev:near
extern _ZN22CAEFrontendAudioEntityD2Ev:near
extern _ZN8CAESoundD2Ev:near
extern _ZTV14CAEAudioEntity:byte
extern _eh_handler_506cd0:near
public _ZN12CAudioEngineD2Ev
.text segment byte public use32 'CODE'
_ZN12CAudioEngineD2Ev:
push -1
push offset _eh_handler_506cd0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
mov dword ptr [esp + 4], esi
lea ecx, [esi + 01F58h]
mov dword ptr [esp + 010h], 3
mov dword ptr [esi + 01F50h], offset _ZTV14CAEAudioEntity
call near ptr _ZN8CAESoundD2Ev
lea ecx, [esi + 01E40h]
mov byte ptr [esp + 010h], 2
mov dword ptr [esi + 01E38h], offset _ZTV14CAEAudioEntity
call near ptr _ZN8CAESoundD2Ev
lea ecx, [esi + 04C4h]
mov byte ptr [esp + 010h], 1
mov dword ptr [esi + 04BCh], offset _ZTV14CAEAudioEntity
call near ptr _ZN8CAESoundD2Ev
lea ecx, [esi + 02A0h]
mov byte ptr [esp + 010h], 0
call near ptr _ZN20CAEScriptAudioEntityD2Ev
lea ecx, [esi + 0B4h]
mov dword ptr [esp + 010h], 0FFFFFFFFh
call near ptr _ZN22CAEFrontendAudioEntityD2Ev
mov ecx, dword ptr [esp + 8]
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
