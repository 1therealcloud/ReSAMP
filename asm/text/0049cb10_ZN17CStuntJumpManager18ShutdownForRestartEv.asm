.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CPool_CStuntJump__clear:near
extern _ZN17CStuntJumpManager11m_iNumJumpsE:byte
extern _ZN17CStuntJumpManager11m_jumpStateE:byte
extern _ZN17CStuntJumpManager12m_bHitRewardE:byte
extern _ZN17CStuntJumpManager15m_iNumCompletedE:byte
extern _ZN17CStuntJumpManager17mp_poolStuntJumpsE:byte
extern _ZN17CStuntJumpManager8m_iTimerE:byte
extern _ZN17CStuntJumpManager9mp_ActiveE:byte
public _ZN17CStuntJumpManager18ShutdownForRestartEv
.text segment byte public use32 'CODE'
_ZN17CStuntJumpManager18ShutdownForRestartEv:
mov ecx, dword ptr ds:[_ZN17CStuntJumpManager17mp_poolStuntJumpsE]
call near ptr _CPool_CStuntJump__clear
xor eax, eax
mov dword ptr ds:[_ZN17CStuntJumpManager9mp_ActiveE], eax
mov byte ptr ds:[_ZN17CStuntJumpManager12m_bHitRewardE], al
mov dword ptr ds:[_ZN17CStuntJumpManager8m_iTimerE], eax
mov dword ptr ds:[_ZN17CStuntJumpManager11m_jumpStateE], eax
mov dword ptr ds:[_ZN17CStuntJumpManager11m_iNumJumpsE], eax
mov dword ptr ds:[_ZN17CStuntJumpManager15m_iNumCompletedE], eax
ret
db 090h,090h,090h,090h
.text ends
end
