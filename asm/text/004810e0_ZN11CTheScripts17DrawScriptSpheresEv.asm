.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10C3dMarkers14PlaceMarkerSetEjtR7CVectorfhhhhtfs:near
extern _ZN11CTheScripts17ScriptSphereArrayE:byte
extern unk_a9126c:byte
extern unk_a91270:byte
extern unk_a9127c:byte
public _ZN11CTheScripts17DrawScriptSpheresEv
public loc_4810e3
public loc_481126
.text segment byte public use32 'CODE'
_ZN11CTheScripts17DrawScriptSpheresEv:
push esi
xor esi, esi
loc_4810e3:
mov al, byte ptr [esi + _ZN11CTheScripts17ScriptSphereArrayE]
test al, al
je short loc_481126
mov eax, dword ptr [esi + unk_a9127c]
mov edx, dword ptr [esi + unk_a9126c]
push 0
push 03DCCCCCDh
push 0800h
push 0E4h
push 0
push 0
push 0FFh
push eax
lea ecx, [esi + unk_a91270]
push ecx
push 1
push edx
call near ptr _ZN10C3dMarkers14PlaceMarkerSetEjtR7CVectorfhhhhtfs
add esp, 02Ch
loc_481126:
add esi, 018h
cmp esi, 0180h
jb short loc_4810e3
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
