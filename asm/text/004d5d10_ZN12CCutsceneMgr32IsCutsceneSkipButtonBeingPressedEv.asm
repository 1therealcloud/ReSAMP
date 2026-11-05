.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPad23NewMouseControllerStateE:byte
extern _ZN4CPad23OldMouseControllerStateE:byte
extern _ZN4CPad6GetPadEi:near
extern _isForegroundWindow:near
extern unk_b72f78:byte
extern unk_b7315c:byte
extern unk_b7317a:byte
extern unk_b731e8:byte
extern unk_b733cc:byte
extern unk_b733ea:byte
public _ZN12CCutsceneMgr32IsCutsceneSkipButtonBeingPressedEv
public loc_4d5d28
public loc_4d5d44
public loc_4d5d62
public loc_4d5d76
public loc_4d5d94
public loc_4d5da0
.text segment byte public use32 'CODE'
_ZN12CCutsceneMgr32IsCutsceneSkipButtonBeingPressedEv:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr [eax + 020h], 0
je short loc_4d5d28
cmp word ptr [eax + 050h], 0
je short loc_4d5da0
loc_4d5d28:
push 0
call near ptr _ZN4CPad6GetPadEi
mov al, byte ptr ds:[_ZN4CPad23NewMouseControllerStateE]
add esp, 4
test al, al
je short loc_4d5d44
mov al, byte ptr ds:[_ZN4CPad23OldMouseControllerStateE]
test al, al
je short loc_4d5da0
loc_4d5d44:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b733cc], 0
je short loc_4d5d62
cmp word ptr ds:[unk_b7315c], 0
je short loc_4d5da0
loc_4d5d62:
cmp word ptr ds:[unk_b733ea], 0
je short loc_4d5d76
cmp word ptr ds:[unk_b7317a], 0
je short loc_4d5da0
loc_4d5d76:
push 0
call near ptr _ZN4CPad6GetPadEi
add esp, 4
cmp word ptr ds:[unk_b731e8], 0
je short loc_4d5d94
cmp word ptr ds:[unk_b72f78], 0
je short loc_4d5da0
loc_4d5d94:
call near ptr _isForegroundWindow
test al, al
je short loc_4d5da0
xor al, al
ret
loc_4d5da0:
mov al, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
