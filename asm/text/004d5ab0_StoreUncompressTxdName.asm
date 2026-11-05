.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CCutsceneMgr29ms_aUncompressedCutsceneAnimsE:byte
extern _ZN12CCutsceneMgr31ms_numUncompressedCutsceneAnimsE:byte
public _?StoreUncompressTxdName
public loc_4d5ac8
.text segment byte public use32 'CODE'
_?StoreUncompressTxdName:
mov eax, dword ptr [esp + 4]
push esi
mov esi, dword ptr ds:[_ZN12CCutsceneMgr31ms_numUncompressedCutsceneAnimsE]
mov ecx, esi
shl ecx, 5
lea edx, [ecx + _ZN12CCutsceneMgr29ms_aUncompressedCutsceneAnimsE]
sub edx, eax
loc_4d5ac8:
mov cl, byte ptr [eax]
mov byte ptr [edx + eax*1], cl
inc eax
test cl, cl
jne short loc_4d5ac8
inc esi
mov dword ptr ds:[_ZN12CCutsceneMgr31ms_numUncompressedCutsceneAnimsE], esi
shl esi, 5
mov byte ptr [esi + _ZN12CCutsceneMgr29ms_aUncompressedCutsceneAnimsE], cl
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
