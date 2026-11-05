.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPad23NewMouseControllerStateE:byte
extern _ZN4CPad23OldMouseControllerStateE:byte
extern _ZN4CPad26PCTempMouseControllerStateE:byte
extern unk_b73405:byte
extern unk_b73406:byte
extern unk_b73407:byte
extern unk_b73408:byte
extern unk_b73409:byte
extern unk_b7340a:byte
extern unk_b73419:byte
extern unk_b7341a:byte
extern unk_b7341b:byte
extern unk_b7341c:byte
extern unk_b7341d:byte
extern unk_b7341e:byte
extern unk_b7342d:byte
extern unk_b7342e:byte
extern unk_b7342f:byte
extern unk_b73430:byte
extern unk_b73431:byte
extern unk_b73432:byte
public _ZN4CPad17ClearMouseHistoryEv
.text segment byte public use32 'CODE'
_ZN4CPad17ClearMouseHistoryEv:
xor al, al
mov byte ptr ds:[_ZN4CPad26PCTempMouseControllerStateE], al
mov byte ptr ds:[unk_b73405], al
mov byte ptr ds:[unk_b73406], al
mov byte ptr ds:[unk_b73407], al
mov byte ptr ds:[unk_b73408], al
mov byte ptr ds:[unk_b73409], al
mov byte ptr ds:[unk_b7340a], al
mov byte ptr ds:[_ZN4CPad23NewMouseControllerStateE], al
mov byte ptr ds:[unk_b73419], al
mov byte ptr ds:[unk_b7341a], al
mov byte ptr ds:[unk_b7341b], al
mov byte ptr ds:[unk_b7341c], al
mov byte ptr ds:[unk_b7341d], al
mov byte ptr ds:[unk_b7341e], al
mov byte ptr ds:[_ZN4CPad23OldMouseControllerStateE], al
mov byte ptr ds:[unk_b7342d], al
mov byte ptr ds:[unk_b7342e], al
mov byte ptr ds:[unk_b7342f], al
mov byte ptr ds:[unk_b73430], al
mov byte ptr ds:[unk_b73431], al
mov byte ptr ds:[unk_b73432], al
ret
db 090h,090h,090h,090h
.text ends
end
