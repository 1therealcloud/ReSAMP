.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z33_rpAtomicResyncInterpolatedSphereP8RpAtomic:near
public _AtomicSync
public loc_749d34
.text segment byte public use32 'CODE'
_AtomicSync:
push esi
mov esi, dword ptr [esp + 8]
test byte ptr [esi + 04Ch], 2
je short loc_749d34
push esi
call near ptr _Z33_rpAtomicResyncInterpolatedSphereP8RpAtomic
add esp, 4
loc_749d34:
mov al, byte ptr [esi + 3]
or al, 1
mov byte ptr [esi + 3], al
mov eax, esi
pop esi
ret
.text ends
end
