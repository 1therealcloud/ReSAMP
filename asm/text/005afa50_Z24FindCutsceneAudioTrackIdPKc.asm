.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _cutsceneData:byte
extern strcasecmp:near
public _Z24FindCutsceneAudioTrackIdPKc
public loc_5afa64
public loc_5afa7e
public loc_5afa85
.text segment byte public use32 'CODE'
_Z24FindCutsceneAudioTrackIdPKc:
mov eax, dword ptr ds:[_cutsceneData]
test eax, eax
push esi
push edi
mov esi, offset _cutsceneData
je short loc_5afa7e
mov edi, dword ptr [esp + 0Ch]
loc_5afa64:
mov eax, dword ptr [esi]
push eax
push edi
call near ptr strcasecmp
add esp, 8
test eax, eax
je short loc_5afa85
mov eax, dword ptr [esi + 8]
add esi, 8
test eax, eax
jne short loc_5afa64
loc_5afa7e:
pop edi
db 066h,0Dh,0FFh,0FFh ; or ax, 0xffff
pop esi
ret
loc_5afa85:
mov ax, word ptr [esi + 4]
pop edi
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
