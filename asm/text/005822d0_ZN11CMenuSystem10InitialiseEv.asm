.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern MenuNumber:byte
extern _ZN11CMenuSystem13SwitchOffMenuEh:near
extern _ZN11CMenuSystem16CurrentMenuInUseE:byte
public _ZN11CMenuSystem10InitialiseEv
public loc_5822d3
public loc_5822e6
.text segment byte public use32 'CODE'
_ZN11CMenuSystem10InitialiseEv:
push esi
xor esi, esi
loc_5822d3:
mov al, byte ptr [esi + MenuNumber]
test al, al
je short loc_5822e6
push esi
call near ptr _ZN11CMenuSystem13SwitchOffMenuEh
add esp, 4
loc_5822e6:
inc esi
cmp esi, 2
jb short loc_5822d3
mov byte ptr ds:[_ZN11CMenuSystem16CurrentMenuInUseE], 0
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
